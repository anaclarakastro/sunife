package Model;

public class Vaga {

    private int id;
    private int cursoId;
    private String descricao;
    private String periodo;

    public Vaga() {}

    public Vaga(int id, int cursoId, String descricao, String periodo) {
        this.id = id;
        this.cursoId = cursoId;
        this.descricao = descricao;
        this.periodo = periodo;
    }

    public int getId() { return id; }
    public void setId(int id) { this.id = id; }

    public int getCursoId() { return cursoId; }
    public void setCursoId(int cursoId) { this.cursoId = cursoId; }

    public String getDescricao() { return descricao; }
    public void setDescricao(String descricao) { this.descricao = descricao; }

    public String getPeriodo() { return periodo; }
    public void setPeriodo(String periodo) { this.periodo = periodo; }
}