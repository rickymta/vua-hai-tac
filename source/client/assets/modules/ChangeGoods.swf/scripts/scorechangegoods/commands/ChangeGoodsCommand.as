package scorechangegoods.commands
{
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   import org.puremvc.as3.patterns.command.SimpleCommand;
   import scorechangegoods.proxy.ChangeGoodsProxy;
   
   public class ChangeGoodsCommand extends SimpleCommand
   {
      
      public function ChangeGoodsCommand()
      {
         super();
      }
      
      override public function execute(param1:INotification) : void
      {
         var _loc2_:ChangeGoodsProxy = facade.retrieveProxy(ChangeGoodsProxy.NAME) as ChangeGoodsProxy;
         switch(param1.getName())
         {
            case NoticeConst.CS_CHANGE_GOODS_GET:
               _loc2_.getPoint();
               break;
            case NoticeConst.CS_CHANGE_GOODS_BUY:
               _loc2_.exchange(param1.getBody().id as int,param1.getBody().count as int);
         }
      }
   }
}

