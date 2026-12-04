BEGIN;
DO $$
BEGIN
    IF current_database() <> 'grupo24' OR to_regprocedure('auth.uid()') IS NOT NULL THEN
        RAISE EXCEPTION 'Use o PostgreSQL acadêmico grupo24.';
    END IF;
END;
$$;

DO $$
DECLARE
    professor uuid := '00000000-0000-0000-0000-000000000004';
    restricao text;
BEGIN
    INSERT INTO public.professor_turma (id_professor, id_turma)
    VALUES (professor, 2);
    RAISE NOTICE 'RN12: vínculo docente na mesma escola aceito.';

    BEGIN
        INSERT INTO public.professor_turma (id_professor, id_turma)
        VALUES (professor, 4);
        RAISE EXCEPTION 'RN12: a operação inválida foi aceita.';
    EXCEPTION WHEN check_violation THEN
        GET STACKED DIAGNOSTICS restricao = CONSTRAINT_NAME;
        IF restricao IS DISTINCT FROM 'rn12_escola_vinculo' THEN
            RAISE;
        END IF;
        RAISE NOTICE 'RN12: vínculo entre escolas barrado (%) — %', SQLSTATE, SQLERRM;
    END;
END;
$$;

ROLLBACK;
