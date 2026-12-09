package depositplanmodule.mvc.model.vo
{
   public class HadFundVO
   {
      
      public var orderID:String;
      
      public var num:int;
      
      public var fund:FundVO;
      
      public var startTime:Number;
      
      public var returned:int;
      
      public var returnedGold:Number;
      
      public var nextCanReturn:Number;
      
      public var nextCanReturnInfo:String;
      
      public var nowCanReturn:Number;
      
      public var canReturns:Vector.<int>;
      
      public var nextReturnTime:Number;
      
      public function HadFundVO()
      {
         super();
      }
   }
}

