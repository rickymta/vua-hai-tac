package valentinesday2014module.mvc.view
{
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.MouseManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import valentinesday2014module.mvc.model.DataProxy;
   import valentinesday2014module.mvc.model.ServiceProxy;
   import valentinesday2014module.mvc.view.components.GoodsComp;
   import valentinesday2014module.mvc.view.components.ValentinesDay2014Comp;
   import valentinesday2014module.mvc.view.utils.GL;
   
   public class ValentinesDay2014Mediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "valentinesday2014module.mvc.view.ValentinesDay2014Mediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      public function ValentinesDay2014Mediator(param1:ValentinesDay2014Comp)
      {
         super(NAME,param1);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData,MainData.getInstance().bagData];
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
            facade.removeCommand(NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_COMMON_READY);
         });
      }
      
      override public function onRemove() : void
      {
         MouseManager.ins.setState(MouseManager.state_none);
         this.comp.btns.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY,NoticeConst.CHRISTMAS2013_BLESSING_VIEW,NoticeConst.CHRISTMAS2013_EXCHANGE,NoticeConst.CHRISTMAS2013_BTN_VISIBLE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY:
               this.comp.initComp(this._dataProxy.dataVO.expendGoodName);
               this.comp.eventTimeLabel.text = this._dataProxy.dataVO.eventsTime;
               this.comp.giftLabel.htmlText = this._dataProxy.expend();
               this.comp.btns.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               break;
            case NoticeConst.CHRISTMAS2013_EXCHANGE:
               this.comp.giftLabel.htmlText = this._dataProxy.expend();
               PopUpCenter.addPopUp(GoodsComp.NAME,new GoodsComp(this._noteBody as Vector.<Vector.<String>>),true,true);
               break;
            case NoticeConst.CHRISTMAS2013_BTN_VISIBLE:
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var okfun:Function;
         var btn:DisplayObject = null;
         var gold:int = 0;
         var proxy:DataProxy = null;
         var event:MouseEvent = param1;
         if(event.target is DisplayObject)
         {
            btn = event.target as DisplayObject;
            switch(event.type)
            {
               case MouseEvent.CLICK:
                  if(btn is SimpleButton)
                  {
                     gold = int(XmlManager.chrismasWelfare.children().(@type == 5).attribute("item").toString().split("|")[2]);
                     if(this._dataProxy.dataVO.expendGoodNumNow < this._dataProxy.dataVO.expendGoodNumNeed)
                     {
                        okfun = function():void
                        {
                           if(gold > MainData.getInstance().userData.gold_num)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{"text":Globalization.getString("Gl.51")});
                              return;
                           }
                           if(MainData.getInstance().bagData.userBag.getLastGridsNum() <= 0)
                           {
                              AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.BAG_FULL,
                                 "textFormat":TextFormatLib.format_0xFF0000_20px_s
                              });
                              return;
                           }
                           _serviceProxy.exchange(1,gold);
                        };
                        proxy = AppFacade.instance.retrieveProxy(DataProxy.NAME) as DataProxy;
                        PopUpCenter.confirmWin(StringUtil.substitute(Globalization.getString("ValentinesDay2014Module.9"),proxy.dataVO.expendGoodName,gold,1),okfun,null,0,true);
                     }
                     else
                     {
                        this._serviceProxy.exchange();
                     }
                  }
            }
         }
      }
      
      public function get comp() : ValentinesDay2014Comp
      {
         return viewComponent as ValentinesDay2014Comp;
      }
   }
}

