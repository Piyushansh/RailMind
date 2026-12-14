// @vitest-environment jsdom
import { render, screen } from '@testing-library/react';
import { MemoryRouter, Route, Routes } from 'react-router-dom';
import { beforeEach, describe, expect, it } from 'vitest';
import { useAuthStore } from '@/store/authStore';
import { ProtectedRoute, RoleRoute } from '@/routes/guards';

describe('route guards', () => {
  beforeEach(() => {
    useAuthStore.getState().clear();
  });

  it('redirects unauthenticated users from protected routes', () => {
    render(
      <MemoryRouter initialEntries={['/bookings']}>
        <Routes>
          <Route element={<ProtectedRoute />}>
            <Route path="/bookings" element={<div>protected</div>} />
          </Route>
          <Route path="/login" element={<div>login page</div>} />
        </Routes>
      </MemoryRouter>,
    );
    expect(screen.getByText('login page')).toBeTruthy();
  });

  it('redirects authenticated users without the required role', () => {
    useAuthStore.setState({
      accessToken: 'token',
      refreshToken: 'refresh',
      user: { id: 1, fullName: 'Test User', email: 'user@test.local', roles: ['USER'] },
    });
    render(
      <MemoryRouter initialEntries={['/admin']}>
        <Routes>
          <Route element={<RoleRoute role="ADMIN" />}>
            <Route path="/admin" element={<div>admin area</div>} />
          </Route>
          <Route path="/dashboard" element={<div>dashboard</div>} />
        </Routes>
      </MemoryRouter>,
    );
    expect(screen.getByText('dashboard')).toBeTruthy();
  });
});
