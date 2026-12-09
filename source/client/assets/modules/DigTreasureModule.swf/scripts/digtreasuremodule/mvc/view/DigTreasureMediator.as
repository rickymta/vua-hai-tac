package digtreasuremodule.mvc.view
{
   import com.greensock.TweenLite;
   import digtreasuremodule.mvc.model.DataProxy;
   import digtreasuremodule.mvc.model.ServiceProxy;
   import digtreasuremodule.mvc.view.components.BatchComp;
   import digtreasuremodule.mvc.view.components.DigTreasureComp;
   import digtreasuremodule.mvc.view.components.HelpComp;
   import digtreasuremodule.mvc.view.utils.GL;
   import digtreasuremodule.mvc.view.utils.TextureName;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.groupwar.GroupWarData;
   import game.manager.MouseManager;
   import game.mvc.NoticeConst;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.Globalization;
   import util.TextStyle;
   
   public class DigTreasureMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "digtreasuremodule.mvc.view.DigTreasureWindowMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      public function DigTreasureMediator(param1:DigTreasureComp)
      {
         var viewComponent:DigTreasureComp = param1;
         super(NAME,viewComponent);
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.DIG_TREASURE_DATA_COMMON_READY);
         });
         this._serviceProxy.getInitData();
      }
      
      override public function onRemove() : void
      {
         this.win.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.win.digArea.removeEventListener(MouseEvent.ROLL_OVER,this._compMouseEvent);
         this.win.digArea.removeEventListener(MouseEvent.ROLL_OUT,this._compMouseEvent);
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.DIG_TREASURE_DATA_READY,NoticeConst.DIG_TREASURE_OK];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.DIG_TREASURE_DATA_READY:
               this.win.setEventTime(this._dataProxy.eventTime());
               this.win.setTreasureMap(this._dataProxy.dataVO.icons);
               this.win.setGoods(this._dataProxy.dataVO.goods);
               if(this._dataProxy.dataVO.digGoldSpend)
               {
                  this.win.setGoldPrompt(this._dataProxy.goldPrompt());
                  this.win.initInfo([this._dataProxy.remainderFree(),this._dataProxy.remainderGold()],1);
               }
               else
               {
                  this.win.initInfo([this._dataProxy.cumulative(),this._dataProxy.remainderNoGold()],0);
               }
               this.win.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this.win.digArea.addEventListener(MouseEvent.ROLL_OVER,this._compMouseEvent);
               this.win.digArea.addEventListener(MouseEvent.ROLL_OUT,this._compMouseEvent);
               break;
            case NoticeConst.DIG_TREASURE_OK:
               if(this._dataProxy.dataVO.digGoldSpend)
               {
                  this.win.remainderNoGold.htmlText = this._dataProxy.remainderFree();
                  this.win.remainderGold.htmlText = this._dataProxy.remainderGold();
               }
               else
               {
                  this.win.remainderNoGold.htmlText = this._dataProxy.remainderNoGold();
               }
               if(this._noteBody)
               {
                  this.win.addOpenBox();
                  TweenLite.to(this.win.openBox,this.win.openBox.totalFrames / Core.stg.frameRate,{
                     "frame":this.win.openBox.totalFrames,
                     "onComplete":this._tweeComplete,
                     "onCompleteParams":[this._noteBody as Vector.<Vector.<String>>]
                  });
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString(GL.NOT_GOODS),
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
               }
               this.win.digArea.mouseEnabled = true;
         }
      }
      
      private function _tweeComplete(param1:Vector.<Vector.<String>>) : void
      {
         this.win.removOpenBoxAddGoods(param1);
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var btn:Sprite = null;
         var tip:String = null;
         var event:MouseEvent = param1;
         if(event.target is Sprite)
         {
            btn = event.target as Sprite;
            switch(event.type)
            {
               case MouseEvent.CLICK:
                  switch(btn.name)
                  {
                     case DigTreasureComp.DIG_AREA:
                        this.win.openBoxPT = new Point(this.win.mouseX,this.win.mouseY);
                        tip = this._dataProxy.check();
                        if(tip == "")
                        {
                           if(Boolean(this._dataProxy.dataVO.digGoldSpend) && this._dataProxy.dataVO.remainderNoGoldDraw == 0)
                           {
                              this._confirmSwitchPOP(function():void
                              {
                                 win.digArea.mouseEnabled = false;
                                 _serviceProxy.dig();
                              },this.win,DigTreasureComp.DIG_AREA,StringUtil.substitute(Globalization.getString(GL.TIP_SPEND_GOLD),this._dataProxy.dataVO.digGoldSpend,"1"));
                           }
                           else
                           {
                              this.win.digArea.mouseEnabled = false;
                              this._serviceProxy.dig();
                           }
                        }
                        else
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":tip,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        break;
                     case TextureName.BTN_BATCH:
                        this.win.openBoxPT = null;
                        tip = this._dataProxy.check();
                        if(tip == "")
                        {
                           if(this.win.batchComp == null)
                           {
                              this.win.batchComp = new BatchComp(this._dataProxy.dataVO.remainderNoGoldDraw,this._dataProxy.dataVO.remainderGoldDraw,this._dataProxy.dataVO.digGoldSpend);
                              this.win.batchComp.addEventListener(BatchComp.EVENT_BATCH_CONFIRM,this._batchConfirm);
                              PopUpCenter.addPopUp(BatchComp.NAME,this.win.batchComp,true,true);
                           }
                           else
                           {
                              this.win.batchComp.updateData(this._dataProxy.dataVO.remainderNoGoldDraw,this._dataProxy.dataVO.remainderGoldDraw);
                              PopUpCenter.addPopUp(BatchComp.NAME,this.win.batchComp,true,true);
                           }
                        }
                        else
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":tip,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        break;
                     case TextureName.BTN_HELP:
                        PopUpCenter.addPopUp(HelpComp.NAME,new HelpComp(this._dataProxy.help()),true,true);
                        break;
                     case TextureName.BTN_LEFT:
                        this.win.switchTreasureMap(this._dataProxy.dataVO.nowPageNum,this._dataProxy.dataVO.nowPageNum--);
                        break;
                     case TextureName.BTN_RIGHT:
                        this.win.switchTreasureMap(this._dataProxy.dataVO.nowPageNum,this._dataProxy.dataVO.nowPageNum++);
                  }
                  break;
               case MouseEvent.ROLL_OVER:
                  MouseManager.ins.setState(MouseManager.state_dig);
                  break;
               case MouseEvent.ROLL_OUT:
                  MouseManager.ins.setState(MouseManager.state_none);
            }
         }
      }
      
      private function _batchConfirm(param1:Event) : void
      {
         var num:int = 0;
         var event:Event = param1;
         if(MainData.getInstance().userData.gold_num < this.win.batchComp.goldSpend)
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString(GL.TIP_NO_GOLD),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
         else
         {
            num = int(this.win.batchComp.input.text);
            if(MainData.getInstance().bagData.temBag.getLastGridsNum() + MainData.getInstance().bagData.userBag.getLastGridsNum() < num)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("bag.81"),
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
            }
            else if(this.win.batchComp.goldSpend)
            {
               this._confirmSwitchPOP(function():void
               {
                  _dataProxy.dataVO.batch = num;
                  _serviceProxy.dig();
               },this.win,BatchComp.NAME,StringUtil.substitute(Globalization.getString(GL.TIP_BATCH_GOLD),this.win.batchComp.goldSpend / this._dataProxy.dataVO.digGoldSpend) + StringUtil.substitute(Globalization.getString(GL.TIP_BATCH_GOLD_NEED),this.win.batchComp.goldSpend));
            }
            else
            {
               this._dataProxy.dataVO.batch = num;
               this._serviceProxy.dig();
            }
         }
      }
      
      private function _confirmSwitchPOP(param1:Function, param2:Sprite, param3:String, param4:String, param5:int = 0) : void
      {
         var pop:ConfirmSwitchShowWindow = null;
         var dt:Array = null;
         var callback:Function = param1;
         var par:Sprite = param2;
         var unique:String = param3;
         var content:String = param4;
         var node:int = param5;
         if(Boolean(node) && Boolean(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node)) || Boolean(GroupWarData.getNotConfirm(unique)))
         {
            callback();
         }
         else
         {
            pop = PopUpCenter.getWinByName(par.name + PopUpCenter.CONFIRM_SWITCH_SHOW_WINDOW + unique) as ConfirmSwitchShowWindow;
            if(Boolean(node) && Boolean(pop))
            {
               pop.cbAlertAgain.isCheck = MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(node);
            }
            pop = PopUpCenter.confirmSwitchShowWin(par,unique,content + TextStyle.CHAR_RETURN_WRAP,callback,null,0,true);
            if(node)
            {
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
                  sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
               });
            }
            else
            {
               (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,function():void
               {
                  if(!pop.isAlertAgain)
                  {
                     GroupWarData.notConfirm[GroupWarData.notConfirm.length] = unique;
                  }
               });
               if(!pop.isAlertAgain)
               {
                  callback();
               }
            }
         }
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().bagData,MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      public function get win() : DigTreasureComp
      {
         return viewComponent as DigTreasureComp;
      }
   }
}

