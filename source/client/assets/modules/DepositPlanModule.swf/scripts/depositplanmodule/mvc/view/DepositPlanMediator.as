package depositplanmodule.mvc.view
{
   import depositplanmodule.mvc.model.DataProxy;
   import depositplanmodule.mvc.model.ServiceProxy;
   import depositplanmodule.mvc.model.vo.FundVO;
   import depositplanmodule.mvc.view.components.DepositPlanComp;
   import depositplanmodule.mvc.view.components.DetailComp;
   import depositplanmodule.mvc.view.components.FundComp;
   import depositplanmodule.mvc.view.components.SendComp;
   import depositplanmodule.mvc.view.utils.GL;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.ChineseString;
   import util.TextStyle;
   import util.openModule;
   import util.time.TimeManager;
   
   public class DepositPlanMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "depositplanmodule.mvc.view.DepositPlanMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      public function DepositPlanMediator(param1:DepositPlanComp)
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
      }
      
      override public function onRemove() : void
      {
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY,NoticeConst.DEPOSIT_PLAN_HAD_FUNDS];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY:
               this.comp.eventTime(this._dataProxy.dataVO.eventTime);
               this.comp.updatePurchased(this._dataProxy.dataVO.purchasedTip);
               this.comp.funds(this._dataProxy.dataVO.eventFunds,this._dataProxy.dataVO.funds,this._dataProxy.dataVO.inEventTime);
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               break;
            case NoticeConst.DEPOSIT_PLAN_HAD_FUNDS:
               this.comp.updatePurchased(this._dataProxy.dataVO.purchasedTip);
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = null;
         var _loc3_:Array = null;
         var _loc4_:String = null;
         var _loc5_:FundVO = null;
         if(param1.target is Sprite && (param1.target as Sprite).buttonMode)
         {
            _loc2_ = param1.target as Sprite;
            _loc3_ = _loc2_.name.split(TextStyle.CHAR_UNDERLINE);
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  switch(_loc3_[0])
                  {
                     case DepositPlanComp.BTN_RECHARGE:
                        sendNotification(NoticeConst.CHARGEGOLD_QUEST);
                        break;
                     case DepositPlanComp.BTN_MY_FUND:
                        openModule(ModuleName.DEPOSIT_PLAN_RETURN_MODULE,true,null,true,true);
                        break;
                     case DepositPlanComp.BTN_BUY:
                        if(TimeManager.getInstance().getTime() > this._dataProxy.dataVO.endTime)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":GL.EVENT_END,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                           this.comp.close();
                        }
                        else
                        {
                           _loc5_ = (_loc2_.parent as FundComp).data;
                           _loc4_ = this._dataProxy.openSendCheck(_loc5_);
                           if(_loc4_)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":_loc4_,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else
                           {
                              PopUpCenter.addPopUp(SendComp.NAME,new SendComp(_loc5_,this._dataProxy.dataVO.max - this._dataProxy.dataVO.purchased,ChineseString.numFloorToString(MainData.getInstance().userData.gold_num,100000)),true,true);
                           }
                        }
                        break;
                     case DepositPlanComp.BTN_DETAIL:
                        _loc5_ = (_loc2_.parent as FundComp).data;
                        PopUpCenter.addPopUp(DetailComp.NAME,new DetailComp(_loc5_,this._dataProxy.dataVO.inEventTime),true,true);
                  }
            }
         }
      }
      
      public function get comp() : DepositPlanComp
      {
         return viewComponent as DepositPlanComp;
      }
   }
}

