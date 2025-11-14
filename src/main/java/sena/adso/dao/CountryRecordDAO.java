package sena.adso.dao;

import java.util.List;
import sena.adso.model.CountryRecord;

public interface CountryRecordDAO {

    List<CountryRecord> getAll();

    CountryRecord getById(int id);

    boolean create(CountryRecord country);

    boolean update(CountryRecord country);

    boolean delete(int id);

    List<CountryRecord> search(String query);
}
