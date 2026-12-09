package gemExplore.mediator
{
   import com.greensock.TweenLite;
   import flash.display.Bitmap;
   import flash.display.DisplayObject;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.data.openSwitch.OpenSwitchEnum;
   import game.items.ItemManager;
   import game.manager.UIManager;
   import game.modules.PackPassWordLock.view.PackPassWordLockDataManager;
   import game.modules.guide.manager.GuideManager;
   import game.modules.guide.step.Step;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import game.xmlParsers.user.VIPManager;
   import gemExplore.command.GemExploreCommand;
   import gemExplore.event.GemExploreEvent;
   import gemExplore.exploreData.ExploreData;
   import gemExplore.proxy.GemExploreProxy;
   import gemExplore.view.ExploreTopSpeedWindow;
   import gemExplore.view.GemExploreWindow;
   import gemExplore.view.ui.component.GemReward;
   import mmo.Core;
   import mmo.ext.color.ColorLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.consumeGuild.ConsumeGuildBelly;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.utils.Guid;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import util.DisplayHelper;
   import util.Globalization;
   
   public class GemExploreMediator extends PirateMediator
   {
      
      public static const NAME:String = "GemExploreMediator";
      
      public var _gemExploreWindow:GemExploreWindow;
      
      private var _exploreId:int = 0;
      
      private var _autoExploreTimer:Timer;
      
      private const ANIMATION_MAX_NUM:uint = 4;
      
      private const ANIMATION_BASE_DURITION:uint = 1;
      
      private const ANIMATION_UP_DURITION:Number = 0.5;
      
      private var tweenIndexKey:uint = 0;
      
      private var xtime:Number = 0.8;
      
      private var ytime:Number = 0.2;
      
      private var defaultColor:uint = ColorLib.yellow;
      
      private var addEffectColor:uint = 65280;
      
      private var reduceEffectColor:uint = 16711680;
      
      private var tweenCollect:Object = {};
      
      private var tweenNum:int = 0;
      
      public function GemExploreMediator(param1:Object = null)
      {
         super(NAME,param1);
         this._gemExploreWindow = param1 as GemExploreWindow;
         this._gemExploreWindow.showHandler = this.showHandler;
         this._gemExploreWindow.closeHandler = this.closeHandler;
         this._gemExploreWindow.addEventListener(GemExploreEvent.EXPLORE,this.exploreHandler);
         this._gemExploreWindow.addEventListener(GemExploreEvent.EXPLORE_ALL,this.exploreAllHandler);
         this._gemExploreWindow.addEventListener(GemExploreEvent.STOP_AUTO_EXPLORE,this.stopExploreAllHandler);
         this._gemExploreWindow.addEventListener(GemExploreEvent.GOLD_EXPLORE,this.onGoldExplore);
         this._gemExploreWindow.addEventListener(GemExploreEvent.SALE,this.onSellOneHandler);
         this._gemExploreWindow.addEventListener(GemExploreEvent.GET_ALL,this.onGetAllHandler);
         this._gemExploreWindow.addEventListener(GemExploreEvent.SALE_ALL,this.onSellHandler);
         this._gemExploreWindow.addEventListener(GemExploreEvent.GET_ONE,this.onGentOneHandler);
         this._gemExploreWindow.exploreMainUI.topSpeedBtn.addEventListener(MouseEvent.CLICK,this.onOPenTopSpeedWin);
      }
      
      public function get exploreId() : int
      {
         return this._exploreId;
      }
      
      private function showHandler(param1:Object) : void
      {
         this._exploreId = int(param1);
         checkDataAvialable(this.onComplete);
         MainData.getInstance().userData.bindSetter("gem_exp",this.updateGemExp);
      }
      
      private function closeHandler() : void
      {
         MainData.getInstance().userData.unBindSetter("gem_exp",this.updateGemExp);
      }
      
      private function onComplete() : void
      {
         var _loc1_:Boolean = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step25));
         this._gemExploreWindow.exploreMainUI.setComposeBtn(_loc1_);
         var _loc2_:Boolean = Boolean(MainData.getInstance().openSwitchData.isAlreadyOpen(OpenSwitchEnum.step49));
         this._gemExploreWindow.exploreMainUI.setIntegralBtn(_loc2_);
         this._gemExploreWindow.isAutoExplore = false;
         this._gemExploreWindow.setExploreScene(ExploreData.instance.getExploreInfoById(this._exploreId));
         var _loc3_:int = int(MainData.getInstance().groupData.roleModle.level);
         this._gemExploreWindow.setSpeedState(_loc3_);
         var _loc4_:int = int(MainData.getInstance().userData.vip);
         this._gemExploreWindow.setAutoBtnView(Boolean(VIPManager.instance.getVIPDataByVIP(_loc4_).getIsOpenAutoExplore()));
         sendNotification(NoticeConst.CS_GETEXPLORE_INFO,{"exploreId":this._exploreId});
         GuideManager.getInstance().getRunningGuide(Step.EXPLORE,this._gemExploreWindow);
      }
      
      override protected function dataSource() : Array
      {
         return [MainData.getInstance().userData,MainData.getInstance().bagData,MainData.getInstance().openSwitchData,MainData.getInstance().closeGoldNoticeData];
      }
      
      public function refreshGemInfo(param1:Boolean = false) : void
      {
         var _loc2_:GemExploreProxy = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
         this._gemExploreWindow.setFreeLabel(_loc2_.freeNum);
         this._gemExploreWindow.updateGemInfo(_loc2_.itemsInfo,_loc2_.getRubbishItem(),_loc2_.hasNewGem,param1);
         this._gemExploreWindow.setSceneStatus(_loc2_.sceneStatus);
         var _loc3_:Array = _loc2_.getGoldExploreInfo(this._exploreId);
         var _loc4_:int = int(_loc2_.sceneStatus[_loc3_[0]]);
         var _loc5_:Boolean = _loc2_.userVip >= 3 ? true : false;
         this._gemExploreWindow.setGoldExplore(_loc5_,_loc3_,_loc4_);
      }
      
      private function getGem() : void
      {
         var _loc4_:GemReward = null;
         var _loc5_:Bitmap = null;
         var _loc6_:Point = null;
         var _loc7_:Point = null;
         this.xtime = 0.8;
         this.ytime = 0.2;
         var _loc1_:GemExploreProxy = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
         var _loc2_:int = int(this._gemExploreWindow.itemsSlotArr.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._gemExploreWindow.itemsSlotArr[_loc3_] as GemReward;
            if(_loc1_.getItemArr.indexOf(_loc4_.itemId) != -1)
            {
               _loc5_ = _loc4_.itemIcon.clone();
               _loc6_ = _loc4_.slot.localToGlobal(new Point(_loc4_.slot.x,_loc4_.slot.y));
               _loc5_.x = _loc6_.x;
               _loc5_.y = _loc6_.y;
               Core.mainView.addChild(_loc5_);
               _loc4_.visible = false;
               _loc4_.slot.clearInfo();
               _loc7_ = new Point(Core.stgW - 100,2);
               TweenLite.to(_loc5_,this.xtime + this.ytime,{
                  "x":_loc7_.x,
                  "y":_loc7_.y,
                  "scaleX":0.5,
                  "scaleY":0.5,
                  "visible":false,
                  "onComplete":this.completeHandler,
                  "onCompleteParams":[_loc5_]
               });
               this.xtime -= 0.1;
               if(_loc3_ == 10)
               {
                  this.xtime = 0.8;
                  this.ytime = 0;
               }
            }
            _loc3_++;
         }
         _loc1_.getItemArr.length = 0;
         this.refreshGemInfo(true);
      }
      
      private function completeHandler(param1:Bitmap) : void
      {
         param1.parent.removeChild(param1);
         param1.bitmapData.dispose();
         param1 = null;
      }
      
      private function autoExplore() : void
      {
         var spendBelly:Number;
         var guildWin:ConsumeGuildBelly = null;
         var userBagGrids:int = 0;
         var stopExplore:Function = function():void
         {
            _gemExploreWindow.isAutoExplore = false;
            if(_autoExploreTimer != null)
            {
               _autoExploreTimer.reset();
               _autoExploreTimer.removeEventListener(TimerEvent.TIMER,onAutoExploreTimer);
            }
            _gemExploreWindow.setAutoImg();
         };
         var proxy:GemExploreProxy = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
         var posArr:Array = proxy.sceneStatus;
         var userBelly:Number = proxy.userBelly;
         var highPos:int = 0;
         var len:int = int(posArr.length);
         var i:int = len - 1;
         while(i >= 0)
         {
            if(posArr[i])
            {
               highPos = i;
               break;
            }
            i--;
         }
         if(highPos == len - 1 && ExploreTopSpeedWindow.SAVE_INFO[2] == 1)
         {
            stopExplore();
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("explore.80"),
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         spendBelly = ExploreData.instance.getSpendByPos(highPos);
         if(userBelly < spendBelly && proxy.freeNum <= 0)
         {
            guildWin = new ConsumeGuildBelly(Globalization.getString("explore.22"));
            PopUpCenter.addPopUp(Guid.getUID(),guildWin,true,true);
            stopExplore();
            return;
         }
         if(proxy.isGemPosFull())
         {
            if(proxy.itemsInfo.length != 0)
            {
               userBagGrids = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
               if(this._gemExploreWindow.onceSaleId.length > 0)
               {
                  sendNotification(NoticeConst.CS_SALE_ITEM,{
                     "exploreId":this._exploreId,
                     "itemId":this._gemExploreWindow.onceSaleId,
                     "itemPos":this._gemExploreWindow.onceSalePos,
                     "itemPointArr":this._gemExploreWindow.saleItemPointArr
                  });
               }
               else if(userBagGrids > 0)
               {
                  sendNotification(NoticeConst.CS_GET_ITEM,{"exploreId":this._exploreId});
               }
               else
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.baoshilanmantishi,
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
                  stopExplore();
               }
            }
            return;
         }
         sendNotification(NoticeConst.CS_EXPLORE,{
            "exploreId":this._exploreId,
            "scenePos":highPos,
            "spend":spendBelly,
            "scenePoint":this._gemExploreWindow.getScenePoint(highPos)
         });
         this._gemExploreWindow.setAutoImg();
      }
      
      private function exploreAllHandler(param1:GemExploreEvent) : void
      {
         var _loc2_:GemExploreProxy = null;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            _loc2_ = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
            if(_loc2_.isGemPosFull())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.baoshilanmantishi,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            if(this._gemExploreWindow.isAutoExplore)
            {
               return;
            }
            this._gemExploreWindow.isAutoExplore = true;
            Core.stg.addEventListener(MouseEvent.CLICK,this.stopAutoExplore);
            this.autoExplore();
            if(this._autoExploreTimer)
            {
               return;
            }
            this._autoExploreTimer = new Timer(300);
         }
      }
      
      private function stopAutoExplore(param1:MouseEvent) : void
      {
         if(Boolean(param1) && param1.target == this._gemExploreWindow.exploreMainUI.autoExploreBtn)
         {
            return;
         }
         this._gemExploreWindow.exploreMainUI.autoExploreImg.visible = false;
         this._gemExploreWindow.isAutoExplore = false;
         Core.stg.removeEventListener(MouseEvent.CLICK,this.stopAutoExplore);
         if(!this._autoExploreTimer)
         {
            return;
         }
         this._autoExploreTimer.reset();
         this._autoExploreTimer.removeEventListener(TimerEvent.TIMER,this.onAutoExploreTimer);
      }
      
      private function onAutoExploreTimer(param1:TimerEvent) : void
      {
         this.autoExplore();
      }
      
      private function stopExploreAllHandler(param1:GemExploreEvent) : void
      {
         this._autoExploreTimer.reset();
         this._autoExploreTimer.removeEventListener(TimerEvent.TIMER,this.onAutoExploreTimer);
      }
      
      private function exploreHandler(param1:GemExploreEvent) : void
      {
         var _loc6_:ConsumeGuildBelly = null;
         var _loc2_:Array = param1.pos;
         var _loc3_:GemExploreProxy = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
         var _loc4_:Number = _loc3_.userBelly;
         var _loc5_:Number = ExploreData.instance.getSpendByPos(_loc2_[0]);
         if(_loc4_ < _loc5_ && _loc3_.freeNum <= 0)
         {
            _loc6_ = new ConsumeGuildBelly(Globalization.getString("explore.22"));
            PopUpCenter.addPopUp(Guid.getUID(),_loc6_,true,true);
            return;
         }
         if(_loc3_.isGemPosFull())
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.baoshilanmantishi,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
            return;
         }
         sendNotification(NoticeConst.CS_EXPLORE,{
            "exploreId":this._exploreId,
            "scenePos":_loc2_[0],
            "spend":_loc5_,
            "scenePoint":param1.itemId[0]
         });
      }
      
      private function onGoldExplore(param1:GemExploreEvent) : void
      {
         var clickCheckHandler:Function;
         var proxy:GemExploreProxy = null;
         var userGold:Number = NaN;
         var spend:int = 0;
         var goldScenePos:int = 0;
         var sendGoldExplore:Function = null;
         var win:ConfirmSwitchShowWindow = null;
         var event:GemExploreEvent = param1;
         sendGoldExplore = function():void
         {
            if(userGold < spend)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.jinbikaiqishibai,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            if(proxy.isGemPosFull())
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.baoshilanmantishi,
                  "textFormat":TextFormatLib.format_0x00FF00_14px
               });
               return;
            }
            sendNotification(NoticeConst.CS_GOLD_EXPLORE,{
               "exploreId":_exploreId,
               "scenePos":goldScenePos,
               "spendGold":spend
            });
         };
         proxy = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
         userGold = Number(MainData.getInstance().userData.gold_num);
         spend = int(proxy.getGoldExploreInfo(this._exploreId)[1]);
         var sceneName:String = ExploreData.instance.getSceneNameByPos(proxy.getGoldExploreInfo(this._exploreId)[0]);
         goldScenePos = int(proxy.getGoldExploreInfo(this._exploreId)[0]);
         var userGrids:int = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.Node_GemExplorer_Gold))
         {
            sendGoldExplore();
         }
         else
         {
            clickCheckHandler = function(param1:Event = null):void
            {
               var _loc2_:Array = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(CloseNoticeFuncNode.Node_GemExplorer_Gold,win.cbAlertAgain.isCheck);
               sendNotification(NoticeConst.CS_SET_COSTNOTICE,_loc2_);
            };
            win = PopUpCenter.getWinByName(this._gemExploreWindow.name + "confirmSwitchShowWindowgoldExplore") as ConfirmSwitchShowWindow;
            win && (win.cbAlertAgain.isCheck = false);
            win = PopUpCenter.confirmSwitchShowWin(this._gemExploreWindow,"goldExplore",StringUtil.substitute(Globalization.huafeijinbikaiqi,spend,sceneName),sendGoldExplore,clickCheckHandler,0,true);
            win.cbAlertAgain.addEventListener(MouseEvent.CLICK,clickCheckHandler);
         }
      }
      
      private function onGentOneHandler(param1:GemExploreEvent) : void
      {
         var _loc2_:GemExploreProxy = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
         var _loc3_:int = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(_loc3_ > 0)
         {
            sendNotification(NoticeConst.CS_GET_ITEM_ONE,{
               "exploreId":this._exploreId,
               "itemId":param1.itemId,
               "itemPos":param1.pos
            });
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.beibaoyimanshiqu,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function onSellOneHandler(param1:GemExploreEvent) : void
      {
         var event:GemExploreEvent = param1;
         var proxy:GemExploreProxy = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
         var sellPosId:int = int(event.pos[0]);
         var itemInfoArr:Array = proxy.itemsInfo;
         var itemTemId:String = itemInfoArr[sellPosId].item_template_id;
         var itemQuality:int = int(ItemManager.getInstance().getItemTemplate(itemTemId).quality);
         var itemName:String = ItemManager.getInstance().getItemTemplate(itemTemId).name;
         if(itemQuality >= 4)
         {
            PopUpCenter.confirmWin(StringUtil.substitute(Globalization.querenmaichu,itemName),function():void
            {
               sendNotification(NoticeConst.CS_SALE_ITEM,{
                  "exploreId":_exploreId,
                  "itemId":event.itemId,
                  "itemPos":event.pos,
                  "itemPointArr":_gemExploreWindow.saleItemPointArr
               });
            },null,0,true);
         }
         else
         {
            sendNotification(NoticeConst.CS_SALE_ITEM,{
               "exploreId":this._exploreId,
               "itemId":event.itemId,
               "itemPos":event.pos,
               "itemPointArr":this._gemExploreWindow.saleItemPointArr
            });
         }
      }
      
      private function onSellHandler(param1:GemExploreEvent) : void
      {
         var _loc2_:GemExploreProxy = null;
         if(!PackPassWordLockDataManager.getInstance().popUpLockWindow())
         {
            _loc2_ = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
            if(_loc2_.itemsInfo.length != 0)
            {
               sendNotification(NoticeConst.CS_SALE_ITEM,{
                  "exploreId":this._exploreId,
                  "itemId":param1.itemId,
                  "itemPos":param1.pos,
                  "itemPointArr":this._gemExploreWindow.saleItemPointArr
               });
            }
         }
      }
      
      private function onGetAllHandler(param1:GemExploreEvent) : void
      {
         var _loc2_:GemExploreProxy = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
         var _loc3_:int = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
         if(_loc3_ > 0)
         {
            sendNotification(NoticeConst.CS_GET_ITEM,{"exploreId":this._exploreId});
         }
         else
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.beibaoyimanshiqu,
               "textFormat":TextFormatLib.format_0x00FF00_14px
            });
         }
      }
      
      private function playSale(param1:Array) : void
      {
         var _loc4_:GemReward = null;
         var _loc5_:Bitmap = null;
         var _loc6_:Point = null;
         var _loc7_:int = 0;
         var _loc8_:GemExploreProxy = null;
         var _loc2_:int = int(param1.length);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_)
         {
            _loc4_ = this._gemExploreWindow.itemsSlotArr[param1[_loc3_]] as GemReward;
            _loc5_ = _loc4_.itemIcon.clone();
            if(_loc5_ != null)
            {
               _loc6_ = _loc4_.slot.localToGlobal(new Point(_loc4_.slot.x,_loc4_.slot.y));
               _loc5_.x = _loc6_.x;
               _loc5_.y = _loc6_.y;
               Core.mainView.addChild(_loc5_);
               TweenLite.to(_loc5_,0.5,{
                  "x":_loc5_.x - _loc5_.width / 4,
                  "y":_loc5_.y - _loc5_.height / 4,
                  "scaleX":1.5,
                  "scaleY":1.5,
                  "alpha":0.2,
                  "visible":false,
                  "onComplete":this.saleTweenLite,
                  "onCompleteParams":[_loc5_]
               });
            }
            _loc3_++;
         }
         this.refreshGemInfo(true);
         if(this._gemExploreWindow.isAutoExplore)
         {
            _loc7_ = int(MainData.getInstance().bagData.userBag.getLastGridsNum());
            if(_loc7_ > 0)
            {
               sendNotification(NoticeConst.CS_GET_ITEM_ONE,{
                  "exploreId":this._exploreId,
                  "itemId":this._gemExploreWindow.autoPickId,
                  "itemPos":this._gemExploreWindow.autoPickPos
               });
               if(this._autoExploreTimer.running)
               {
                  return;
               }
               this._autoExploreTimer.start();
               this._autoExploreTimer.addEventListener(TimerEvent.TIMER,this.onAutoExploreTimer);
            }
            else
            {
               _loc8_ = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
               if(_loc8_.isGemPosFull())
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.beibaoyimanshiqu,
                     "textFormat":TextFormatLib.format_0x00FF00_14px
                  });
                  this._gemExploreWindow.isAutoExplore = false;
                  if(this._autoExploreTimer != null)
                  {
                     this._autoExploreTimer.reset();
                     this._autoExploreTimer.removeEventListener(TimerEvent.TIMER,this.onAutoExploreTimer);
                  }
                  this._gemExploreWindow.setAutoImg();
               }
            }
         }
      }
      
      private function saleTweenLite(param1:Bitmap) : void
      {
         param1.parent.removeChild(param1);
         param1.bitmapData.dispose();
         param1 = null;
      }
      
      override public function onRegister() : void
      {
         if(!facade.hasProxy(GemExploreProxy.NAME))
         {
            facade.registerProxy(new GemExploreProxy());
         }
         facade.registerCommand(NoticeConst.CS_GETEXPLORE_INFO,GemExploreCommand);
         facade.registerCommand(NoticeConst.CS_EXPLORE,GemExploreCommand);
         facade.registerCommand(NoticeConst.CS_SALE_ITEM,GemExploreCommand);
         facade.registerCommand(NoticeConst.CS_GOLD_EXPLORE,GemExploreCommand);
         facade.registerCommand(NoticeConst.CS_GET_ITEM,GemExploreCommand);
         facade.registerCommand(NoticeConst.CS_GET_ITEM_ONE,GemExploreCommand);
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(GemExploreProxy.NAME);
         facade.removeCommand(NoticeConst.CS_GETEXPLORE_INFO);
         facade.removeCommand(NoticeConst.CS_EXPLORE);
         facade.removeCommand(NoticeConst.CS_SALE_ITEM);
         facade.removeCommand(NoticeConst.CS_GOLD_EXPLORE);
         facade.removeCommand(NoticeConst.CS_GET_ITEM);
         facade.removeCommand(NoticeConst.CS_GET_ITEM_ONE);
      }
      
      private function updateGemExp(param1:Object) : void
      {
         this._gemExploreWindow.exploreMainUI.exLabel.text = MainData.getInstance().userData.gem_exp + "";
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:GemExploreProxy = facade.retrieveProxy(GemExploreProxy.NAME) as GemExploreProxy;
         var _loc3_:Object = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.SC_GETEXPLORE_INFO:
               this.refreshGemInfo(true);
               this._gemExploreWindow.updateGemIntegral(_loc2_.gemIntegral,_loc2_.gemCream);
               break;
            case NoticeConst.SC_EXPLORE:
               this.refreshGemInfo();
               if(this._gemExploreWindow.isAutoExplore)
               {
                  if(this._autoExploreTimer.running)
                  {
                     return;
                  }
                  this._autoExploreTimer.start();
                  this._autoExploreTimer.addEventListener(TimerEvent.TIMER,this.onAutoExploreTimer);
               }
               break;
            case NoticeConst.SC_SALE_ITEM:
               this.refreshGemInfo();
               break;
            case NoticeConst.SC_GOLD_EXPLORE:
               this.refreshGemInfo();
               break;
            case NoticeConst.SC_SALE_PLAY:
               this.playSale(param1.getBody() as Array);
               break;
            case NoticeConst.SC_GET_ITEM:
               this.getGem();
               break;
            case NoticeConst.STAGE_RESIZE:
               this._gemExploreWindow.exploreMainUI.stageResize();
               break;
            case NoticeConst.SC_TOPSPEED_EXPLORE_EFFECT:
               this.playAnimation(this._gemExploreWindow.exploreMainUI.experienceIconContainer,{"value":param1.getBody().getExp});
               break;
            case NoticeConst.CS_PLAY_BATTLE_RECORD:
               this.stopAutoExplore(null);
               break;
            case NoticeConst.SC_GEM_INTEGRAL_EXPLODE:
            case NoticeConst.SC_EXCHANGE_GEM:
               this._gemExploreWindow.updateGemIntegral(_loc2_.gemIntegral,_loc2_.gemCream);
               break;
            case NoticeConst.SC_REFRESH_GEM_INTEGRAL:
               _loc2_.gemIntegral = _loc3_.integral;
               _loc2_.gemCream = _loc3_.cream;
               this._gemExploreWindow.updateGemIntegral(_loc2_.gemIntegral,_loc2_.gemCream);
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GETEXPLORE_INFO,NoticeConst.SC_EXPLORE,NoticeConst.SC_SALE_ITEM,NoticeConst.SC_GOLD_EXPLORE,NoticeConst.SC_GET_ITEM,NoticeConst.SC_SALE_PLAY,NoticeConst.STAGE_RESIZE,NoticeConst.CS_PLAY_BATTLE_RECORD,NoticeConst.SC_GEM_INTEGRAL_EXPLODE,NoticeConst.SC_EXCHANGE_GEM,NoticeConst.SC_REFRESH_GEM_INTEGRAL,NoticeConst.SC_TOPSPEED_EXPLORE_EFFECT];
      }
      
      private function onOPenTopSpeedWin(param1:MouseEvent) : void
      {
         var _loc2_:ModuleParams = null;
         if(!(param1.target as Button).enabled)
         {
            return;
         }
         if(PopUpCenter.containsWin(ExploreTopSpeedWindow.NAME))
         {
            PopUpCenter.removePopUp(ExploreTopSpeedWindow.NAME);
         }
         else
         {
            _loc2_ = new ModuleParams(ModuleName.module_GemTopSpeedExploreWin,ModuleParams.act_Open);
            _loc2_.isCenter = true;
            _loc2_.isModel = true;
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,_loc2_);
         }
      }
      
      private function initTopSpeed() : void
      {
         this._gemExploreWindow.exploreMainUI.exLabel.text = MainData.getInstance().userData.gem_exp + "";
         if(MainData.getInstance().groupData.roleModle.level >= ExploreTopSpeedWindow.TOPSPEEDEXPLORE_NEEDLEVEL)
         {
            this._gemExploreWindow.exploreMainUI.topSpeedBtnContainer.unSetToolTip();
            this._gemExploreWindow.exploreMainUI.topSpeedBtn.enabled = true;
         }
         else
         {
            this._gemExploreWindow.exploreMainUI.topSpeedBtnContainer.setToolTip(StringUtil.substitute(Globalization.getString("explore.51"),ExploreTopSpeedWindow.TOPSPEEDEXPLORE_NEEDLEVEL));
            this._gemExploreWindow.exploreMainUI.topSpeedBtn.enabled = false;
         }
      }
      
      public function playAnimation(param1:DisplayObject, param2:Object = null) : void
      {
         var _loc3_:Point = param1.parent.localToGlobal(new Point(param1.x + param1.width * 0.25,param1.y + param1.height * 0.25));
         var _loc4_:int = int(this.ANIMATION_MAX_NUM);
         var _loc5_:uint = this.ANIMATION_BASE_DURITION;
         var _loc6_:int = 0;
         while(_loc6_ < _loc4_ - 1)
         {
            ++this.tweenIndexKey;
            this.animationHandler(_loc3_,_loc5_);
            _loc5_ += this.ANIMATION_UP_DURITION;
            _loc6_++;
         }
         this.animationHandler(_loc3_,_loc5_,param2);
      }
      
      private function animationHandler(param1:Point, param2:Number, param3:Object = null) : void
      {
         var lastTime:Number;
         var mc:UISkin;
         var t:uint = 0;
         var point:Point = param1;
         var baseTime:Number = param2;
         var data:Object = param3;
         ++this.tweenIndexKey;
         t = this.tweenIndexKey;
         lastTime = 1;
         lastTime = baseTime + Math.random() * 0.5;
         mc = UIManager.getUISkin("grainYellow");
         mc.x = 555;
         mc.y = 490;
         Core.mainView.addChild(mc);
         this.tweenCollect[this.tweenIndexKey] = TweenLite.to(mc,lastTime,{
            "x":point.x,
            "y":point.y,
            "onComplete":function onComplete():void
            {
               var _loc1_:* = tweenCollect[t];
               if(_loc1_)
               {
                  if(_loc1_.target)
                  {
                     DisplayHelper.removeFromStage(_loc1_.target as DisplayObject);
                  }
                  _loc1_.kill();
               }
               delete tweenCollect[t];
               if(data != null)
               {
                  labelEffect(data.value,true);
               }
            }
         });
      }
      
      private function labelEffect(param1:int, param2:Boolean = false) : void
      {
         var _loc3_:Boolean = false;
         _loc3_ = param1 > 0;
         this._gemExploreWindow.exploreMainUI.exLabel.textColor = this.defaultColor;
         if(!param2)
         {
            return;
         }
         TweenLite.killTweensOf(this._gemExploreWindow.exploreMainUI.exLabel);
         this.tweenNum = 0;
         var _loc4_:uint = _loc3_ ? this.addEffectColor : this.reduceEffectColor;
         this.tweenToColor(_loc4_);
      }
      
      private function tweenToColor(param1:uint) : void
      {
         if(this.tweenNum > 1)
         {
            this._gemExploreWindow.exploreMainUI.exLabel.textColor = this.defaultColor;
            return;
         }
         this._gemExploreWindow.exploreMainUI.exLabel.textColor = param1;
         TweenLite.to(this._gemExploreWindow.exploreMainUI.exLabel,0.5,{
            "onComplete":this.tweenToDefColor,
            "onCompleteParams":[param1]
         });
         this._gemExploreWindow.exploreMainUI.experienceEffectIcon.visible = true;
         ++this.tweenNum;
      }
      
      private function tweenToDefColor(param1:int) : void
      {
         this._gemExploreWindow.exploreMainUI.exLabel.textColor = this.defaultColor;
         TweenLite.to(this._gemExploreWindow.exploreMainUI.exLabel,0.5,{
            "onComplete":this.tweenToColor,
            "onCompleteParams":[param1]
         });
         this._gemExploreWindow.exploreMainUI.experienceEffectIcon.visible = false;
      }
   }
}

