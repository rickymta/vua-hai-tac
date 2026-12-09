package game.modules.rideDecoration.mediator
{
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.rideDecoration.RideDecorationData;
   import game.modules.rideDecoration.command.DecorationCommand;
   import game.modules.rideDecoration.proxy.DecorationProxy;
   import game.modules.rideDecoration.view.RideDecorationPane;
   import game.mvc.NoticeConst;
   import org.puremvc.as3.interfaces.INotification;
   
   public class DecorationMediator extends PirateMediator
   {
      
      public static const NAME:String = "game.modules.rideDecoration.mediator";
      
      private var _rideDecorationPane:RideDecorationPane;
      
      public function DecorationMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._rideDecorationPane = param1 as RideDecorationPane;
         var _loc2_:RideDecorationData = MainData.getInstance().rideDecorationData;
         _loc2_.resetAvailable();
         checkDataAvialable(this.onComplete);
      }
      
      private function onComplete() : void
      {
         this._rideDecorationPane.initUI();
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().rideDecorationData];
      }
      
      override public function onRegister() : void
      {
         facade.registerProxy(new DecorationProxy());
         facade.registerCommand(NoticeConst.CS_EQUIP_DECORATION,DecorationCommand);
         facade.registerCommand(NoticeConst.CS_REINFORCE_DECORATION,DecorationCommand);
         facade.registerCommand(NoticeConst.CS_DECORATIONDEFTNATURE,DecorationCommand);
         facade.registerCommand(NoticeConst.CS_DECORATIONREPLACE,DecorationCommand);
         facade.registerCommand(NoticeConst.CS_HOUSEDECORATIONINHERIT,DecorationCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(DecorationProxy.NAME);
         facade.removeCommand(NoticeConst.CS_EQUIP_DECORATION);
         facade.removeCommand(NoticeConst.CS_REINFORCE_DECORATION);
         facade.removeCommand(NoticeConst.CS_DECORATIONDEFTNATURE);
         facade.removeCommand(NoticeConst.CS_DECORATIONREPLACE);
         facade.removeCommand(NoticeConst.CS_HOUSEDECORATIONINHERIT);
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_EQUIP_DECORATION:
               this._rideDecorationPane.decorationUI.updateDecorationItem(int(_loc2_));
               this._rideDecorationPane.decorationUI.updateEquipProperty();
               break;
            case NoticeConst.SC_REINFORCE_DECORATION:
               if(_loc2_.isSuccess)
               {
                  this._rideDecorationPane.decorationUI.updateDecorationLevel(_loc2_.pos);
                  this._rideDecorationPane.decorationUI.updateEquipProperty();
                  this._rideDecorationPane.posStrentgth(_loc2_.pos);
               }
               this._rideDecorationPane.strengthUI.playEffect(_loc2_.isSuccess);
               break;
            case NoticeConst.DECORATIONNATURE:
               this._rideDecorationPane.decorationDeft.setData(_loc2_);
               break;
            case NoticeConst.SC_DECORATIONDEFTNATURE:
               this._rideDecorationPane.decorationDeft.updataData(_loc2_[0],_loc2_[1]);
               this._rideDecorationPane.decorationUI.updateEquipProperty();
               break;
            case NoticeConst.SC_DECORATIONREPLACE:
               this._rideDecorationPane.decorationDeft.replaceData(_loc2_);
               this._rideDecorationPane.decorationUI.updateEquipProperty();
               this._rideDecorationPane.decorationInherit.updateData(int(_loc2_));
               break;
            case NoticeConst.SC_HOUSEDECORATIONINHERIT:
               this._rideDecorationPane.decorationInherit.setData();
               this._rideDecorationPane.decorationUI.updateEquipProperty();
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_EQUIP_DECORATION,NoticeConst.SC_REINFORCE_DECORATION,NoticeConst.DECORATIONNATURE,NoticeConst.SC_DECORATIONDEFTNATURE,NoticeConst.SC_DECORATIONREPLACE,NoticeConst.SC_HOUSEDECORATIONINHERIT];
      }
   }
}

