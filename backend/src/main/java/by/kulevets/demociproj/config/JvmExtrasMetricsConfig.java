package by.kulevets.demociproj.config;

import io.github.mweirauch.micrometer.jvm.extras.ProcessMemoryMetrics;
import io.github.mweirauch.micrometer.jvm.extras.ProcessThreadMetrics;
import io.micrometer.core.instrument.binder.MeterBinder;
import org.springframework.context.annotation.Bean;
import org.springframework.context.annotation.Configuration;

/**
 * Метрики процесса JVM из /proc/self/status (Linux):
 * process_memory_vss_bytes, process_memory_rss_bytes, process_memory_swap_bytes,
 * process_threads — для панели «JVM Process Memory» дашборда Grafana 4701.
 * Spring Boot сам регистрирует бины MeterBinder в реестре Micrometer.
 */
@Configuration
public class JvmExtrasMetricsConfig {

    @Bean
    public MeterBinder processMemoryMetrics() {
        return new ProcessMemoryMetrics();
    }

    @Bean
    public MeterBinder processThreadMetrics() {
        return new ProcessThreadMetrics();
    }
}
