package com.railmind.notification;

import ch.qos.logback.classic.Logger;
import ch.qos.logback.classic.spi.ILoggingEvent;
import ch.qos.logback.core.read.ListAppender;
import org.junit.jupiter.api.Test;
import org.slf4j.LoggerFactory;

import static org.assertj.core.api.Assertions.assertThat;

class MockEmailSenderSecurityTest {
    @Test
    void logsRecipientAndSubjectButNotSensitiveBody() {
        Logger logger = (Logger) LoggerFactory.getLogger(NotificationService.MockEmailSender.class);
        ListAppender<ILoggingEvent> appender = new ListAppender<>();
        appender.start();
        logger.addAppender(appender);
        try {
            new NotificationService.MockEmailSender().send(
                    "passenger@railmind.demo",
                    "Reset your password",
                    "Use this token: secret-verification-token");
            String logs = appender.list.stream().map(ILoggingEvent::getFormattedMessage)
                    .reduce("", (a, b) -> a + "\n" + b);
            assertThat(logs).contains("passenger@railmind.demo");
            assertThat(logs).contains("Reset your password");
            assertThat(logs).doesNotContain("secret-verification-token");
        } finally {
            logger.detachAppender(appender);
        }
    }
}
