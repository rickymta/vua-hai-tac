package game.items.framework.interfaces
{
   public interface IDressInterface
   {
      
      function get isChangeModel() : int;
      
      function get lvLimit() : int;
      
      function get splitID() : int;
      
      function get dressType() : int;
      
      function get canDressHero() : String;
      
      function get heroMaterialTo() : String;
      
      function get improveProperty() : String;
      
      function get showEver() : int;
      
      function get type() : int;
      
      function get bornLevel() : int;
      
      function get grownUp() : String;
      
      function get strengthId() : int;
      
      function get canSplit() : Boolean;
   }
}

