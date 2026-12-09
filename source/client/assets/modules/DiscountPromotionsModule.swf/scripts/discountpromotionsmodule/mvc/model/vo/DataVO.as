package discountpromotionsmodule.mvc.model.vo
{
   public class DataVO
   {
      
      public var eventTime:String;
      
      public var eventEndTime:Number;
      
      public var goods:Vector.<GoodVO>;
      
      public var singlePageShowMax:int;
      
      public var totalPages:int;
      
      public var goodsNum:int;
      
      public function DataVO()
      {
         super();
      }
   }
}

