package kr.or.ddit.config;

import net.nurigo.sdk.NurigoApp;
import net.nurigo.sdk.message.service.DefaultMessageService;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.context.annotation.*;

@Configuration
public class SmsConfig {
  @Bean
  public DefaultMessageService solapiMessageService(
      @Value("${solapi.api-key}") String apiKey,
      @Value("${solapi.api-secret}") String apiSecret) {
    return NurigoApp.INSTANCE.initialize(apiKey, apiSecret, "https://api.solapi.com");
  }
}
