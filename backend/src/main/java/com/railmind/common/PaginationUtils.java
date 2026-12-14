package com.railmind.common;

import com.railmind.common.exceptions.AppExceptions.BadRequestException;
import org.springframework.data.domain.Sort;

import java.util.Locale;
import java.util.Set;

public final class PaginationUtils {
    private PaginationUtils() {}

    public static int page(int page) {
        if (page < 0) throw new BadRequestException("page must be zero or greater.");
        return page;
    }

    public static int size(int size) {
        if (size < 1) throw new BadRequestException("size must be between 1 and 100.");
        return Math.min(size, 100);
    }

    public static Sort sort(String sortBy, String sortDir, Set<String> allowedFields, String defaultField) {
        if (sortBy == null || !allowedFields.contains(sortBy)) {
            throw new BadRequestException("sortBy contains an unsupported field.");
        }
        Sort.Direction direction = "desc".equalsIgnoreCase(sortDir)
                ? Sort.Direction.DESC : "asc".equalsIgnoreCase(sortDir)
                ? Sort.Direction.ASC : null;
        if (direction == null) throw new BadRequestException("sortDir must be asc or desc.");
        return Sort.by(direction, sortBy);
    }
}
