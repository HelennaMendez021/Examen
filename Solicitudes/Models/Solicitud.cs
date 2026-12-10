using System.ComponentModel.DataAnnotations;
using System.ComponentModel.DataAnnotations.Schema;

namespace Solicitudes.Models
{
    [Table("Solicitud")]
    public class Solicitud
    {
        [Key]
        [Column("id_Solicitud")]
        public int Id { get; set; }

        [Required(ErrorMessage = "El solicitante es obligatorio.")]
        [StringLength(100)]
        [Column("solicitante")]
        public string Solicitante { get; set; } = string.Empty;

        [Required(ErrorMessage = "El correo es obligatorio.")]
        [EmailAddress(ErrorMessage = "Ingresa un correo válido.")]
        [StringLength(150)]
        [Column("correo")]
        public string Correo { get; set; } = string.Empty;

        [Required(ErrorMessage = "El título es obligatorio.")]
        [StringLength(150, ErrorMessage = "Máximo 150 caracteres.")]
        [Column("titulo")]
        public string Titulo { get; set; } = string.Empty;

        [Required(ErrorMessage = "La descripción es obligatoria.")]
        [StringLength(1000)]
        [Column("descripcion")]
        public string Descripcion { get; set; } = string.Empty;

        [Required(ErrorMessage = "Selecciona una prioridad.")]
        [Column("prioridad")]
        public string Prioridad { get; set; } = string.Empty;

        [Column("estado")]
        public string Estado { get; set; } = "Nueva";

        [Column("fechaCreacion")]
        public DateTime FechaCreacion { get; set; }
    }
}