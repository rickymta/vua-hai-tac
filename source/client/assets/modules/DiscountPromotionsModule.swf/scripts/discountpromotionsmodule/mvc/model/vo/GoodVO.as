package discountpromotionsmodule.mvc.model.vo
{
   import game.items.framework.interfaces.IBasicInterface;
   
   public class GoodVO
   {
      
      public var id:int;
      
      public var IItem:IBasicInterface;
      
      public var originalCost:String;
      
      public var cost:String;
      
      public var discount:String;
      
      public var limit:Boolean;
      
      public var buyLimit:int;
      
      public var endTime:Number;
      
      public var remainder:int;
      
      public var purchased:int;
      
      public var canBuy:int;
      
      public function GoodVO()
      {
         super();
      }
   }
}

