# Solr for Dovecot Docker Image

A Docker container that provides Apache Solr 9.9.0 pre-configured for use with Dovecot's FTS functionality.

## Features

- Based on official Solr 9.9.0 image
- ICU tokenizer plugin enabled for better text analysis. It was also required for dovecot schema for Solr 7.7.0
- Pre-configured `dovecot` core with official Dovecot schema and configuration
- Ready-to-use setup for Dovecot FTS integration

## Quick Start

### Build the image
```bash
docker build -t solr-dovecot .
```

### Run the container
```bash
docker run -p 8983:8983 solr-dovecot
```

### Run with shell access (for debugging)
```bash
docker run -it -p 8983:8983 --entrypoint /bin/bash solr-dovecot
```

## Access

Once running, the Solr admin interface will be available at:
```
http://localhost:8983/solr/
```

The Dovecot core will be accessible at:
```
http://localhost:8983/solr/dovecot/
```

## Integration with Dovecot

To use this Solr instance with Dovecot, configure your Dovecot FTS settings to point to:
```
http://your-docker-host:8983/solr/dovecot/
```
Example:
```
mail_plugins {
  fts = yes
  fts_solr = yes
}
fts_autoindex = yes
fts_driver = solr

language en {
  default = yes
}

fts solr {
  url = http://<ip>:8983/solr/dovecot
  batch_size = 1000
}

# The query required to iterate over you users
userdb_sql_iterate_query = SELECT mailbox_name AS username, domain_name AS domain, mailbox_name || '@' || domain_name AS user FROM mailboxes;
```

## Ports

- **8983**: Solr HTTP interface

## Volumes

The container uses the default Solr data directory `/var/solr/data`. You can mount this as a volume for data persistence, but in this case pre-configured dovecot core will be not available:

```bash
docker run -p 8983:8983 -v solr_data:/var/solr/data solr-dovecot
```

## References

- [Apache Solr Documentation](https://solr.apache.org/guide/)
- [Dovecot FTS Solr Documentation](https://doc.dovecot.org/2.4.1/core/plugins/fts_solr.html#apache-solr-fts-plugin-fts-solr)
- [Official Dovecot Solr Configuration can be found here](https://github.com/dovecot/core/tree/main/doc)

## License

See [LICENSE](LICENSE) file for details.