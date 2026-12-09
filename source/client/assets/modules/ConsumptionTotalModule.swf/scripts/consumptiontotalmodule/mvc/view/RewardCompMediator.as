package consumptiontotalmodule.mvc.view
{
   import consumptiontotalmodule.mvc.model.DataProxy;
   import consumptiontotalmodule.mvc.model.ServiceProxy;
   import consumptiontotalmodule.mvc.model.utils.RetState;
   import consumptiontotalmodule.mvc.view.components.DataButton;
   import consumptiontotalmodule.mvc.view.components.RewardComp;
   import consumptiontotalmodule.mvc.view.utils.GL;
   import consumptiontotalmodule.mvc.view.utils.TextStyle;
   import flash.events.MouseEvent;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   
   public class RewardCompMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "ConsumptionTotalRewardCompMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _voProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      public function RewardCompMediator(param1:RewardComp)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         this._voProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         this.reward.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:DataButton = null;
         var _loc3_:String = null;
         var _loc4_:int = 0;
         if(param1.target is DataButton)
         {
            _loc2_ = param1.target as DataButton;
            _loc4_ = int(_loc2_.data.index);
            _loc3_ = this._canRequest(_loc4_);
            this._checkReward(_loc3_);
            if(_loc3_ != RetState.FULL)
            {
               sendNotification(NoticeConst.CONSUMPTION_TOTAL_VO_REWARD_GET);
               this._serviceProxy.getReward(_loc2_.data.id,String(_loc4_));
            }
         }
      }
      
      private function _checkReward(param1:String, param2:int = 0, param3:Object = null) : void
      {
         switch(param1)
         {
            case RetState.FULL:
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString(GL.BGA_NO_TIP),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               break;
            case RetState.OVER:
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString(GL.OVER),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               break;
            case RetState.OK:
               this._voProxy.updateRelevantData(param3);
               this.reward.btns[param2].enabled = false;
               this.reward.btns[param2].text = Globalization.getString(GL.REWARD_OVER);
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":this.reward.btns[param2].data.tip,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
         }
      }
      
      private function _canRequest(param1:int) : String
      {
         var _loc4_:int = 0;
         var _loc2_:String = "";
         var _loc3_:String = this._voProxy.getDataXML()[param1][5];
         if(_loc3_)
         {
            _loc4_ = int((_loc3_.split(TextStyle.CHAR_COMMA) as Array).length);
            if(_loc4_ > this._voProxy.getLastGridsNum())
            {
               _loc2_ = RetState.FULL;
               this._voProxy.setDataRewardState(_loc2_);
            }
         }
         return _loc2_;
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.CONSUMPTION_TOTAL_VO_XML_READY,NoticeConst.CONSUMPTION_TOTAL_VO_INIT_READY,NoticeConst.CONSUMPTION_TOTAL_VO_REWARD_READY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.CONSUMPTION_TOTAL_VO_XML_READY:
               this.reward.setRewardContent(this._noteBody as Vector.<Vector.<String>>);
               break;
            case NoticeConst.CONSUMPTION_TOTAL_VO_INIT_READY:
               this.reward.changeBTNEnabled(this._noteBody);
               break;
            case NoticeConst.CONSUMPTION_TOTAL_VO_REWARD_READY:
               this._checkReward(String((this._noteBody as Array)[0]),int((this._noteBody as Array)[1]),(this._noteBody as Array)[2]);
         }
      }
      
      public function get reward() : RewardComp
      {
         return viewComponent as RewardComp;
      }
   }
}

