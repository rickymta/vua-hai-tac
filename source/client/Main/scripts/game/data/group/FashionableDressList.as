package game.data.group
{
   import game.items.framework.items.FashionDress;
   
   public class FashionableDressList
   {
      
      public var clothes:FashionDress;
      
      public function FashionableDressList()
      {
         super();
      }
      
      public function removeAll() : void
      {
         this.clothes = null;
      }
      
      public function getDress() : FashionDress
      {
         return this.clothes;
      }
      
      public function setDressAt(param1:FashionDress) : void
      {
         this.clothes = param1;
      }
      
      public function get hasDress() : Boolean
      {
         return this.clothes != null;
      }
      
      public function get dressList() : Array
      {
         var _loc1_:Array = [];
         this.clothes != null && _loc1_.push(this.clothes);
         return _loc1_;
      }
   }
}

