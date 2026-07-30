package cloud.thanhln.vanhien.module.user.repository;

import cloud.thanhln.vanhien.module.user.entity.Role;
import org.springframework.data.jpa.repository.JpaRepository;
import java.util.Optional;

public interface RoleRepository extends JpaRepository<Role, Integer> {
    Optional<Role> findByName(String name);
}
