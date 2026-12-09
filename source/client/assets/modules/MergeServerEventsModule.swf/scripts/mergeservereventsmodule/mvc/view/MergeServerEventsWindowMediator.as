package mergeservereventsmodule.mvc.view
{
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.mvc.NoticeConst;
   import mergeservereventsmodule.mvc.model.DataProxy;
   import mergeservereventsmodule.mvc.model.ServiceProxy;
   import mergeservereventsmodule.mvc.view.components.MenuComp;
   import mergeservereventsmodule.mvc.view.components.MergeServerEventsWindowComp;
   import mergeservereventsmodule.mvc.view.components.RewardComp;
   import mergeservereventsmodule.mvc.view.utils.TextStyle;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.tab.TabButton;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   
   public class MergeServerEventsWindowMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "mergeservereventsmodule.mvc.view.MergeServerEventsWindowMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      public function MergeServerEventsWindowMediator(param1:MergeServerEventsWindowComp)
      {
         super(NAME,param1);
      }
      
      override public function onRegister() : void
      {
         this.win.showHander = this._show;
      }
      
      private function _show(param1:Object) : void
      {
         var data:Object = param1;
         this.win.addEventListener(this.win.EVENT_CLOSE,this._close);
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.MERGE_SERVER_EVENTS_DATA_COMMON_READY);
         });
         this._serviceProxy.getStartTime();
         this._serviceProxy.getConfig(data as XMLList);
         this._serviceProxy.getEndDate();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MERGE_SERVER_EVENTS_DATA_READY,NoticeConst.MERGE_SERVER_EVENTS_DATA_REWARD_LAST_READY,NoticeConst.MERGE_SERVER_EVENTS_DATA_REWARD_READY];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Vector.<Vector.<String>> = null;
         var _loc3_:Array = null;
         var _loc4_:Array = null;
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MERGE_SERVER_EVENTS_DATA_READY:
               this.win.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               _loc4_ = this._dataProxy.getDataEvents();
               _loc3_ = this._dataProxy.getDataEndDate();
               _loc2_ = this._dataProxy.getDataConfig();
               if(_loc4_.length)
               {
                  if(_loc4_[0] == 0)
                  {
                     this._serviceProxy.getRewardLast();
                  }
                  else
                  {
                     this.win.content.setContent(_loc2_,this._dataProxy.getDataStartTime(),_loc3_,_loc4_[0],this._dataProxy.getDataRewardContent(),this._dataProxy.getDataRewardLast());
                  }
                  this.win.menu.setMenu(_loc4_,_loc2_);
               }
               break;
            case NoticeConst.MERGE_SERVER_EVENTS_DATA_REWARD_LAST_READY:
               _loc4_ = this._dataProxy.getDataEvents();
               _loc3_ = this._dataProxy.getDataEndDate();
               _loc2_ = this._dataProxy.getDataConfig();
               this.win.content.setContent(_loc2_,this._dataProxy.getDataStartTime(),_loc3_,0,this._dataProxy.getDataRewardContent(),this._dataProxy.getDataRewardLast());
               break;
            case NoticeConst.MERGE_SERVER_EVENTS_DATA_REWARD_READY:
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":(this._noteBody as Array)[0],
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               (this.win.content.rewards[0] as RewardComp).setReceived((this._noteBody as Array)[1],(this._noteBody as Array)[2]);
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:Sprite = null;
         var _loc3_:Array = null;
         if(param1.target is Sprite && (param1.target as Sprite).buttonMode)
         {
            _loc2_ = param1.target as Sprite;
            _loc3_ = _loc2_.name.split(TextStyle.CHAR_UNDERLINE);
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  switch(_loc3_[0])
                  {
                     case MenuComp.MENU_BTN:
                        this.win.menu.selected = _loc2_ as TabButton;
                        this.win.content.setContent(this._dataProxy.getDataConfig(),this._dataProxy.getDataStartTime(),this._dataProxy.getDataEndDate(),_loc3_[1],this._dataProxy.getDataRewardContent(),this._dataProxy.getDataRewardLast());
                        break;
                     case RewardComp.REWARD_BTN:
                        (this.win.content.rewards[0] as RewardComp).rewardBTN.enabled = false;
                        this._serviceProxy.getReward();
                  }
            }
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().userData];
      }
      
      private function _close(param1:Event) : void
      {
         this._serviceProxy.removeSocketCallback();
      }
      
      private function get _serviceProxy() : ServiceProxy
      {
         return facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
      }
      
      private function get _dataProxy() : DataProxy
      {
         return facade.retrieveProxy(DataProxy.NAME) as DataProxy;
      }
      
      public function get win() : MergeServerEventsWindowComp
      {
         return viewComponent as MergeServerEventsWindowComp;
      }
   }
}

