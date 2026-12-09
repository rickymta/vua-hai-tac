package devilfruittreemodule.mvc.view
{
   import devilfruittreemodule.mvc.model.DataProxy;
   import devilfruittreemodule.mvc.model.ServiceProxy;
   import devilfruittreemodule.mvc.view.components.DevilFruitTreeComp;
   import devilfruittreemodule.mvc.view.components.SendComp;
   import devilfruittreemodule.mvc.view.components.TopComp;
   import devilfruittreemodule.mvc.view.utils.GL;
   import devilfruittreemodule.mvc.view.utils.Texture;
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Rectangle;
   import flash.utils.Timer;
   import game.core.scene.GameScene;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.groupwar.GroupWarData;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.activity.view.DevilTreeHelpPanel;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.Core;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.IMediator;
   import org.puremvc.as3.interfaces.INotification;
   import util.TextStyle;
   import util.openModule;
   import util.time.TimeManager;
   
   public class DevilFruitTreeMediator extends PirateMediator implements IMediator
   {
      
      public static const NAME:String = "devilfruittreemodule.mvc.view.DevilFruitTreeMediator";
      
      private var _noteName:String;
      
      private var _noteBody:Object;
      
      private var _dataProxy:DataProxy;
      
      private var _serviceProxy:ServiceProxy;
      
      private var _timer:Timer;
      
      public function DevilFruitTreeMediator(param1:DevilFruitTreeComp)
      {
         super(NAME,param1);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().groupData];
      }
      
      override public function onRegister() : void
      {
         this._dataProxy = facade.retrieveProxy(DataProxy.NAME) as DataProxy;
         this._serviceProxy = facade.retrieveProxy(ServiceProxy.NAME) as ServiceProxy;
         checkDataAvialable(function():void
         {
            sendNotification(NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_COMMON_READY);
         });
      }
      
      override public function onRemove() : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.DONATEBAG,ModuleParams.act_Close));
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.DONATEPANEL,ModuleParams.act_Close));
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.WORLD_TREE_PRIZE_MODULE,ModuleParams.act_Close));
         this.comp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.sendComp.removeEventListener(MouseEvent.CLICK,this._compMouseEvent);
         this.comp.removeEventListener(MouseEvent.MOUSE_DOWN,this._compMouseEvent);
         this.comp.removeEventListener(MouseEvent.MOUSE_UP,this._compMouseEvent);
         this.comp.removeEventListener(MouseEvent.ROLL_OUT,this._compMouseEvent);
         this._killTimer();
         super.onRemove();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.STAGE_RESIZE,NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY,NoticeConst.DEVIL_FRUIT_TREE_TOP,NoticeConst.DEVIL_FRUIT_TREE_GROW,NoticeConst.DEVIL_FRUIT_TREE_RECENTLY_CONTRIBUTE,NoticeConst.DONATEITEM,NoticeConst.DEVIL_FRUIT_TREE_MY_DONATION,NoticeConst.DEVIL_FRUIT_TREE_KILL_REFRESH_CD];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         this._noteName = param1.getName();
         this._noteBody = param1.getBody();
         switch(this._noteName)
         {
            case NoticeConst.STAGE_RESIZE:
               this.comp.layout();
               break;
            case NoticeConst.MUTEX_IS_LIVE_FALSE_SCENE_DATA_READY:
               this.comp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this.comp.sendComp.addEventListener(MouseEvent.CLICK,this._compMouseEvent);
               this.comp.addEventListener(MouseEvent.MOUSE_DOWN,this._compMouseEvent);
               this.comp.addEventListener(MouseEvent.MOUSE_UP,this._compMouseEvent);
               this.comp.addEventListener(MouseEvent.ROLL_OUT,this._compMouseEvent);
               this._setTimer();
               this.comp.top.myTotalData.text = String(this._dataProxy.dataVO.allEventMyTotalDonation);
               break;
            case NoticeConst.DEVIL_FRUIT_TREE_TOP:
               this.comp.top.topUpdate(this._noteBody[0],this._noteBody[1]);
               this.comp.top.myTopUpdate(this._noteBody[0],this._noteBody[2],this._noteBody[3],this._noteBody[4]);
               break;
            case NoticeConst.DEVIL_FRUIT_TREE_GROW:
               this.comp.treeLevelUpdate(this._dataProxy.dataVO.treeLevelStyle[this._dataProxy.dataVO.treeLevel - 1],this._dataProxy.dataVO.treeLevel,Boolean(this._dataProxy.dataVO.treeLevel > this._dataProxy.dataVO.showArrowLevel),int(this._noteBody));
               this.comp.growBar.update(this._dataProxy.dataVO.nowLevelTreeGrow,this._dataProxy.dataVO.upLevelNeedTreeGrow);
               break;
            case NoticeConst.DEVIL_FRUIT_TREE_RECENTLY_CONTRIBUTE:
               this.comp.recentDonate.setData(this._noteBody as Array);
               break;
            case NoticeConst.DONATEITEM:
               this._serviceProxy.contributeByItem(0,(this._noteBody as Array)[0],(this._noteBody as Array)[1]);
               break;
            case NoticeConst.DEVIL_FRUIT_TREE_MY_DONATION:
               this.comp.top.myTotalData.text = String(this._dataProxy.dataVO.allEventMyTotalDonation);
               this.comp.top.myDonationUpdate(int(this._noteBody[1]));
               if(int(this._noteBody[0]) == 1)
               {
                  this.comp.playOnce(Texture.GOLD_ANIMATION,this.comp,(this.comp.treeBG.width >> 1) - 50,Core.stgH >> 1);
               }
               else if(int(this._noteBody[0]) == 2)
               {
                  this.comp.playOnce(Texture.BELLY_ANIMATION,this.comp,(this.comp.treeBG.width >> 1) - 50,Core.stgH >> 1);
               }
               break;
            case NoticeConst.DEVIL_FRUIT_TREE_KILL_REFRESH_CD:
               this._killRefreshCD();
         }
      }
      
      private function _compMouseEvent(param1:MouseEvent) : void
      {
         var btn:Sprite = null;
         var data:Array = null;
         var tip:String = null;
         var w:Number = NaN;
         var h:Number = NaN;
         var num:int = 0;
         var event:MouseEvent = param1;
         if(event.target is Sprite)
         {
            btn = event.target as Sprite;
            data = btn.name.split(TextStyle.CHAR_UNDERLINE);
            switch(event.type)
            {
               case MouseEvent.CLICK:
                  switch(data[0])
                  {
                     case DevilFruitTreeComp.BTN_HELP:
                        PopUpCenter.addPopUp(DevilTreeHelpPanel.NAME,new DevilTreeHelpPanel(),true,true);
                        break;
                     case DevilFruitTreeComp.BTN_REWARD:
                        openModule(ModuleName.WORLD_TREE_PRIZE_MODULE,true,null,true,true);
                        break;
                     case DevilFruitTreeComp.BTN_RETURN:
                        GameScene.closeScene(GameScene.DEVIL_FRUIT_TREE_MODULE);
                        break;
                     case DevilFruitTreeComp.BTN_DONATE_GOODS:
                        if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
                        {
                           tip = this._dataProxy.donationCheck();
                           if(tip)
                           {
                              sendNotification(NoticeConst.POP_TEXT_TIPS,{
                                 "text":tip,
                                 "textFormat":TextFormatLib.format_0x00FF00_14px
                              });
                           }
                           else
                           {
                              openModule(ModuleName.DONATEBAG,false,this._dataProxy.dataVO.levelLimit,true,true);
                              openModule(ModuleName.DONATEPANEL,false,this._dataProxy.dataVO.nowEventMyTotalDonation);
                           }
                        }
                        break;
                     case DevilFruitTreeComp.BTN_SEND_GOLD:
                        tip = this._dataProxy.donationCheck();
                        if(tip)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":tip,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this.comp.openSendComp(1,this._dataProxy.dataVO.goldRatio,this._dataProxy.dataVO.goldInk,MainData.getInstance().userData.gold_num);
                        }
                        break;
                     case DevilFruitTreeComp.BTN_SEND_BELLY:
                        tip = this._dataProxy.donationCheck();
                        if(tip)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":tip,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this.comp.openSendComp(2,this._dataProxy.dataVO.bellyRatio,this._dataProxy.dataVO.bellyInk,MainData.getInstance().userData.belly_num);
                        }
                        break;
                     case SendComp.BTN_OPTION_SEND_COMP:
                        this.comp.sendComp.update(String(int(data[1]) + int(this.comp.sendComp.input.text)));
                        break;
                     case SendComp.BTN_RESET_SEND_COMP:
                        this.comp.sendComp.update();
                        break;
                     case SendComp.BTN_CONFIRM_SEND_COMP:
                        num = int(this.comp.sendComp.input.text);
                        tip = this._dataProxy.donationCheck(this.comp.sendComp.type,num);
                        if(tip)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":tip,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else if(this.comp.sendComp.type == 1)
                        {
                           this._confirmSwitchPOP(function():void
                           {
                              _serviceProxy.contributeByMoney(comp.sendComp.type,num,comp.sendComp.donation);
                              comp.sendComp.close();
                           },this.comp,SendComp.NAME,StringUtil.substitute(GL.TIP_CONFIRM,String(num)),CloseNoticeFuncNode.NODE_DEVIL_FRUIT_TREE_GOLD);
                        }
                        else
                        {
                           this._serviceProxy.contributeByMoney(this.comp.sendComp.type,num,this.comp.sendComp.donation);
                           this.comp.sendComp.close();
                        }
                        break;
                     case SendComp.BTN_CANCEL_SEND_COMP:
                        this.comp.sendComp.close();
                        break;
                     case DevilFruitTreeComp.BTN_REFRESH_TOP:
                        if(this._dataProxy.dataVO.refreshCD[1])
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":GL.TIP_CD,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this._dataProxy.dataVO.refreshTop = true;
                           this._serviceProxy.rank();
                        }
                        break;
                     case TopComp.BTN_KILL_REFRESH_CD:
                        num = this._dataProxy.killRefreshCDGold();
                        if(MainData.getInstance().userData.gold_num < num)
                        {
                           sendNotification(NoticeConst.POP_TEXT_TIPS,{
                              "text":GL.TIP_KILL_CD_NO_GOLD,
                              "textFormat":TextFormatLib.format_0x00FF00_14px
                           });
                        }
                        else
                        {
                           this._confirmSwitchPOP(function():void
                           {
                              _serviceProxy.killRefreshCD();
                           },this.comp,NoticeConst.DEVIL_FRUIT_TREE_KILL_REFRESH_CD,StringUtil.substitute(GL.TIP_KILL_CD,num),CloseNoticeFuncNode.NODE_DEVIL_FRUIT_TREE_KILL_REFRESH_CD);
                        }
                  }
                  break;
               case MouseEvent.MOUSE_DOWN:
                  if(btn == this.comp.treeLayer)
                  {
                     w = this.comp.treeBG.width - Core.stgW;
                     h = this.comp.treeBG.height - Core.stgH;
                     if(h != 0)
                     {
                        this.comp.treeLayer.startDrag(false,new Rectangle(-w,Core.stgH,w,h));
                     }
                  }
                  break;
               case MouseEvent.MOUSE_UP:
               case MouseEvent.ROLL_OUT:
                  this.comp.treeLayer.stopDrag();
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
      
      private function _timerHandler(param1:TimerEvent) : void
      {
         var _loc2_:Number = Number(TimeManager.getInstance().getTime());
         if(this._dataProxy.dataVO.treeSayCD[0])
         {
            if(!this._dataProxy.dataVO.treeSayState && _loc2_ > this._dataProxy.dataVO.treeSayCD[0])
            {
               this._dataProxy.dataVO.treeSayState = true;
               this.comp.treeSayUpdate(this._dataProxy.treeSayContent());
            }
            else if(this._dataProxy.dataVO.treeSayState && _loc2_ > this._dataProxy.dataVO.treeSayCD[1])
            {
               this._dataProxy.treeSayTime();
               this._dataProxy.dataVO.treeSayState = false;
               this.comp.treeSayUpdate();
            }
         }
         if(this._dataProxy.dataVO.refreshCD[1])
         {
            if(!this.comp.refreshCDLabel.visible)
            {
               this.comp.refreshCDLabel.visible = true;
               this.comp.killRefreshCD.visible = true;
            }
            this.comp.refreshCDLabel.text = TextStyle.formatTime(_loc2_,this._dataProxy.dataVO.refreshCD[0],this._dataProxy.dataVO.refreshCD[1],true);
            if(this._dataProxy.dataVO.refreshCD[1] < _loc2_)
            {
               this._killRefreshCD();
            }
         }
         if(_loc2_ < this._dataProxy.dataVO.donationEndTime)
         {
            this.comp.rewardLableUpdate(GL.REWARD_CD_TITLE + TextStyle.formatTime(_loc2_,0,this._dataProxy.dataVO.donationEndTime));
         }
         else
         {
            this.comp.rewardLableUpdate(GL.REWARD_END);
         }
         if(this._dataProxy.dataVO.treeLevel > this._dataProxy.dataVO.showArrowLevel)
         {
            this.comp.arrowState();
         }
      }
      
      private function _killRefreshCD() : void
      {
         this._dataProxy.dataVO.refreshCD[1] = 0;
         this.comp.refreshCDLabel.text = "";
         this.comp.refreshCDLabel.visible = false;
         this.comp.killRefreshCD.visible = false;
      }
      
      private function _setTimer() : void
      {
         if(this._timer == null)
         {
            this._timer = new Timer(1000);
            this._timer.addEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer.start();
         }
      }
      
      private function _killTimer() : void
      {
         if(this._timer)
         {
            this._timer.reset();
            this._timer.removeEventListener(TimerEvent.TIMER,this._timerHandler);
            this._timer = null;
         }
      }
      
      public function get comp() : DevilFruitTreeComp
      {
         return viewComponent as DevilFruitTreeComp;
      }
   }
}

