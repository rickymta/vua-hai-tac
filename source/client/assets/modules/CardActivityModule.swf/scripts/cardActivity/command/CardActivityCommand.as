package cardActivity.command
{
   import cardActivity.proxy.CardActivityProxy;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   
   public class CardActivityCommand extends SimpleCommand
   {
      
      public function CardActivityCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc3_:Object = null;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:int = 0;
         var _loc7_:Object = null;
         var _loc8_:int = 0;
         var _loc9_:String = null;
         var _loc2_:CardActivityProxy = facade.retrieveProxy(CardActivityProxy.NAME) as CardActivityProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_ADD_CARD:
               _loc3_ = param1.getBody();
               _loc4_ = int(_loc3_[0]);
               _loc5_ = int(_loc3_[1]);
               _loc6_ = int(_loc3_[2]);
               _loc2_.addCardHand(_loc4_,_loc5_,_loc6_);
               break;
            case NoticeConst.CS_EXCHANGE_CARD_ITEM:
               _loc7_ = param1.getBody();
               _loc8_ = int(_loc7_[0]);
               _loc9_ = _loc7_[1];
               _loc2_.exchangeCardHandler(_loc8_,_loc9_);
               break;
            case NoticeConst.CS_ADD_CARD_NUM:
               _loc2_.getAddNum();
         }
      }
   }
}

