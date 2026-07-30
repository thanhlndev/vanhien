package cloud.thanhln.vanhien;

import org.springframework.boot.SpringApplication;
import org.springframework.boot.autoconfigure.SpringBootApplication;
import org.springframework.data.jpa.repository.config.EnableJpaAuditing;

@SpringBootApplication
@EnableJpaAuditing
public class VanhienApplication {

	public static void main(String[] args) {
		SpringApplication.run(VanhienApplication.class, args);
	}

}
