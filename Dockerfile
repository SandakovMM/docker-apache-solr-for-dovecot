FROM solr:9.9.0

USER root

RUN cp /opt/solr/modules/analysis-extras/lib/icu4j-*.jar /opt/solr/lib/ && \
    cp /opt/solr/modules/analysis-extras/lib/lucene-analysis-icu-*.jar /opt/solr/lib/

USER solr

RUN mkdir -p /var/solr/data

RUN /opt/solr/bin/solr start -p 8983 && \
    /opt/solr/bin/solr create -c dovecot && \
    /opt/solr/bin/solr stop

RUN rm -f /var/solr/data/dovecot/conf/schema.xml && \
    rm -f /var/solr/data/dovecot/conf/managed-schema.xml && \
    rm -f /var/solr/data/dovecot/conf/solrconfig.xml

RUN wget -O /var/solr/data/dovecot/conf/solrconfig.xml \
        https://raw.githubusercontent.com/dovecot/core/main/doc/solr-config-9.xml
RUN wget -O /var/solr/data/dovecot/conf/schema.xml \
        https://raw.githubusercontent.com/dovecot/core/main/doc/solr-schema-9.xml


ENTRYPOINT ["docker-entrypoint.sh"]
CMD ["solr-foreground"]
