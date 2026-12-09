package christmas2013module.mvc.view
{
   import christmas2013module.mvc.model.DataProxy;
   import christmas2013module.mvc.model.ServiceProxy;
   import christmas2013module.mvc.view.components.BlessingViewComp;
   import christmas2013module.mvc.view.components.Christmas2013Comp;
   import christmas2013module.mvc.view.components.GoodsComp;
   import christmas2013module.mvc.view.utils.GL;
   import christmas2013module.mvc.view.utils.Texture;
   import flash.display.DisplayObject;
   import flash.display.SimpleButton;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.Environment;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.manager.MouseManager;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.tab.TabButton;
   import mmo.ui.control.tab.TabPane;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.openModule;
   import util.time.TimeManager;
   
   public class Christmas2013Mediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "christmas2013module.mvc.view.Christmas2013Mediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      public function Christmas2013Mediator(param1:Christmas2013Comp)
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
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY,NoticeConst.CHRISTMAS2013_BLESSING_VIEW,NoticeConst.CHRISTMAS2013_EXCHANGE,NoticeConst.CHRISTMAS2013_BTN_VISIBLE,NoticeConst.SC_CHRISTMAS_NUM_REFRESH,NoticeConst.CHRISTMAS_LEFTNUM_REFRESH];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.MUTEX_IS_LIVE_FALSE_WINDOW_DATA_READY:
               this._serviceProxy.exchangeInfo(2);
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               break;
            case NoticeConst.CHRISTMAS2013_BLESSING_VIEW:
               PopUpCenter.addPopUp(BlessingViewComp.NAME,new BlessingViewComp(String(this._noteBody)),true,true);
               break;
            case NoticeConst.CHRISTMAS2013_EXCHANGE:
               this.comp.expends[this._noteBody[0]].label.htmlText = this._dataProxy.expend(this._noteBody[0]);
               PopUpCenter.addPopUp(GoodsComp.NAME,new GoodsComp(this._noteBody[1],this._noteBody[2]),true,true);
               break;
            case NoticeConst.CHRISTMAS2013_BTN_VISIBLE:
               this.comp.treeBTNVisible(this._noteBody[0],Boolean(this._noteBody[1]));
               break;
            case NoticeConst.SC_CHRISTMAS_NUM_REFRESH:
               if(this._dataProxy.dataVO.expendGoodName.length == 2)
               {
                  this.comp.initComp(this._dataProxy.dataVO.eventsName,this._dataProxy.dataVO.eventsTime,this._dataProxy.dataVO.eventsInfo,this._dataProxy.dataVO.eventsType,[this._dataProxy.expend(0),this._dataProxy.expend(1)]);
               }
               else
               {
                  this.comp.initComp(this._dataProxy.dataVO.eventsName,this._dataProxy.dataVO.eventsTime,this._dataProxy.dataVO.eventsInfo,this._dataProxy.dataVO.eventsType);
               }
               break;
            case NoticeConst.CHRISTMAS_LEFTNUM_REFRESH:
               this.comp.infoLbrefreshLb();
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var _loc2_:DisplayObject = null;
         var _loc3_:int = 0;
         if(param1.target is DisplayObject)
         {
            _loc2_ = param1.target as DisplayObject;
            switch(param1.type)
            {
               case MouseEvent.CLICK:
                  if(_loc2_ is TabButton)
                  {
                     MouseManager.ins.setState(MouseManager.state_none);
                     _loc3_ = this._dataProxy.dataVO.eventsType[(_loc2_.parent as TabPane).selectedIndex];
                     if(_loc3_ == 1)
                     {
                        this.comp.treeBTNState(true);
                     }
                     else if(_loc3_ == 2)
                     {
                        this.comp.treeBTNState(false);
                     }
                  }
                  else if(_loc2_ is SimpleButton)
                  {
                     if(_loc2_.name == Christmas2013Comp.BTN_EXPEND_A)
                     {
                        if(this._dataProxy.dataVO.nowGoodNum[0] < this._dataProxy.dataVO.needGoodNum[0])
                        {
                           MouseManager.ins.setState(MouseManager.state_none);
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":this._dataProxy.dataVO.expendGoodName[0] + GL.NUM_NOT,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           MouseManager.ins.setState(Texture.MOUSE_EXPEND_A);
                           this.comp.playOnce(Texture.TREE_EFFECT_BTN,266,-72);
                        }
                     }
                     else if(_loc2_.name == Christmas2013Comp.BTN_EXPEND_B)
                     {
                        if(this._dataProxy.dataVO.nowGoodNum[1] < this._dataProxy.dataVO.needGoodNum[1])
                        {
                           MouseManager.ins.setState(MouseManager.state_none);
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":this._dataProxy.dataVO.expendGoodName[1] + GL.NUM_NOT,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           MouseManager.ins.setState(Texture.MOUSE_EXPEND_B);
                           this.comp.playOnce(Texture.TREE_EFFECT_BTN,266,-72);
                        }
                     }
                     else if(MouseManager.ins.getState() == Texture.MOUSE_EXPEND_A)
                     {
                        if(this._dataProxy.dataVO.nowGoodNum[0] < this._dataProxy.dataVO.needGoodNum[0])
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":this._dataProxy.dataVO.expendGoodName[0] + GL.NUM_NOT,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this._serviceProxy.exchange(1,_loc2_.parent.getChildIndex(_loc2_));
                        }
                     }
                     else if(MouseManager.ins.getState() == Texture.MOUSE_EXPEND_B)
                     {
                        if(this._dataProxy.dataVO.nowGoodNum[1] < this._dataProxy.dataVO.needGoodNum[1])
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":this._dataProxy.dataVO.expendGoodName[1] + GL.NUM_NOT,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this._serviceProxy.exchange(2,_loc2_.parent.getChildIndex(_loc2_));
                        }
                     }
                     else
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":GL.PLEASE_SELECT,
                           "textFormat":TextFormatLib.format_0x00FF00_14px
                        });
                     }
                  }
                  else
                  {
                     switch(_loc2_.name)
                     {
                        case Christmas2013Comp.BTN_BLESSING_SEND:
                           this._horn();
                           break;
                        case Christmas2013Comp.BTN_BLESSING_VIEW:
                           this._serviceProxy.history();
                           break;
                        default:
                           if(MouseManager.ins.getState() != MouseManager.state_none)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":GL.PLEASE_CLICK,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                     }
                  }
            }
         }
      }
      
      private function _horn() : void
      {
         var canSayInWorldAndHorn:Function = function():Boolean
         {
            if(!Environment.loadingParams.hasOwnProperty("openDateTime"))
            {
               return false;
            }
            var _loc1_:int = int(MainData.getInstance().groupData.roleModle.level);
            var _loc2_:Number = Number(TimeManager.getInstance().getTime());
            var _loc3_:Array = Environment.loadingParams.openDateTime.toString().split("-");
            var _loc4_:Number = 1440 * 3600000 + new Date(_loc3_[0],_loc3_[1] - 1,_loc3_[2],_loc3_[3],_loc3_[4],_loc3_[5]).time;
            if(_loc2_ >= _loc4_)
            {
               if(_loc1_ >= 38)
               {
                  return true;
               }
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("chat.45"),38),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "point":new Point(50,480)
               });
               return false;
            }
            if(_loc1_ < 20)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":StringUtil.substitute(Globalization.getString("chat.45"),20),
                  "textFormat":TextFormatLib.format_0xFF0000_12px,
                  "point":new Point(50,480)
               });
               return false;
            }
            return true;
         };
         if(canSayInWorldAndHorn())
         {
            openModule(ModuleName.module_BoardHornInput,true,null,true,true);
         }
      }
      
      public function get comp() : Christmas2013Comp
      {
         return viewComponent as Christmas2013Comp;
      }
   }
}

