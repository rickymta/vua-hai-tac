package depositplanmodule.mvc.view
{
   import depositplanmodule.mvc.model.DataProxy;
   import depositplanmodule.mvc.model.ServiceProxy;
   import depositplanmodule.mvc.model.vo.FundVO;
   import depositplanmodule.mvc.view.components.DepositPlanReturnComp;
   import depositplanmodule.mvc.view.components.DetailComp;
   import depositplanmodule.mvc.view.components.HadFundComp;
   import depositplanmodule.mvc.view.components.ReturnGoldComp;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.TextStyle;
   import util.openModule;
   
   public class DepositPlanReturnMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "depositplanmodule.mvc.view.DepositPlanReturnMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      public function DepositPlanReturnMediator(param1:DepositPlanReturnComp)
      {
         super(NAME,param1);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData];
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         });
         this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      override public function onRemove() : void
      {
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.DEPOSIT_PLAN_HAD_FUNDS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.DEPOSIT_PLAN_HAD_FUNDS:
               this.comp.updateContent(this._dataProxy.dataVO.hadFunds);
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = null;
         var _loc3_:Array = null;
         var _loc4_:FundVO = null;
         if(param1.target is Sprite && (param1.target as Sprite).buttonMode)
         {
            _loc2_ = param1.target as Sprite;
            _loc3_ = _loc2_.name.split(TextStyle.CHAR_UNDERLINE);
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  switch(_loc3_[0])
                  {
                     case DepositPlanReturnComp.BTN_RECEIVE:
                        PopUpCenter.addPopUp(ReturnGoldComp.NAME,new ReturnGoldComp((_loc2_.parent.parent as HadFundComp).data),true,true);
                        break;
                     case DepositPlanReturnComp.BTN_DETAIL:
                        _loc4_ = (_loc2_.parent.parent as HadFundComp).data.fund;
                        PopUpCenter.addPopUp(DetailComp.NAME,new DetailComp(_loc4_,this._dataProxy.dataVO.inEventTime),true,true);
                        break;
                     case DepositPlanReturnComp.BTN_VIEW:
                        this.comp.close();
                        if(!PopUpCenter.containsWin(ModuleName.DEPOSIT_PLAN_MODULE))
                        {
                           openModule(ModuleName.DEPOSIT_PLAN_MODULE);
                        }
                  }
            }
         }
      }
      
      public function get comp() : DepositPlanReturnComp
      {
         return viewComponent as DepositPlanReturnComp;
      }
   }
}

