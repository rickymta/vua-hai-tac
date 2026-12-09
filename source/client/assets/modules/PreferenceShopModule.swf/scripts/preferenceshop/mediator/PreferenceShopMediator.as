package preferenceshop.mediator
{
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.bag.BagData;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.manager.XmlManager;
   import game.mvc.NoticeConst;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.SwitchButton;
   import mmo.ui.control.window.ConfirmSwitchShowWindow;
   import mmo.ui.event.ButtonEvent;
   import mx.utils.StringUtil;
   import org.puremvc.as3.interfaces.INotification;
   import preferenceshop.command.PreferenceShopCommand;
   import preferenceshop.proxy.PreferenceShopProxy;
   import preferenceshop.view.PreferenceShopWindow;
   import preferenceshop.view.SingleItem;
   import util.Globalization;
   import util.time.TimeManager;
   
   public class PreferenceShopMediator extends PirateMediator
   {
      
      public static const NAME:String = "preferenceshop.mediator.PreferenceShopMediator";
      
      private var buyType:int = 1;
      
      private var shopInfo:Object;
      
      private var isRun:Boolean;
      
      private var timer:Timer;
      
      public function PreferenceShopMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.preferenceWin().showHander = this.showHandler;
         this.preferenceWin().dayBtn.addEventListener(MouseEvent.CLICK,this.dayHandler);
         this.preferenceWin().lvlBtn.addEventListener(MouseEvent.CLICK,this.lvlHandler);
         this.preferenceWin().vipBtn.addEventListener(MouseEvent.CLICK,this.vipHandler);
      }
      
      private function dayHandler(param1:MouseEvent) : void
      {
         this.buyType = 1;
         this.preferenceWin()._dayComp.visible = true;
         this.preferenceWin().dayBtn.isCheck = true;
         this.preferenceWin().lvlBtn.isCheck = false;
         this.preferenceWin().vipBtn.isCheck = false;
         this.preferenceWin()._lvlComp.visible = false;
         this.preferenceWin()._vipComp.visible = false;
      }
      
      private function lvlHandler(param1:MouseEvent) : void
      {
         if(this.buyType == 2)
         {
            return;
         }
         this.buyType = 2;
         var _loc2_:Object = this.shopInfo.levelexchange;
         this.updateLvl(_loc2_);
         this.preferenceWin()._dayComp.visible = false;
         this.preferenceWin().dayBtn.isCheck = false;
         this.preferenceWin().lvlBtn.isCheck = true;
         this.preferenceWin().vipBtn.isCheck = false;
         this.preferenceWin()._lvlComp.visible = true;
         this.preferenceWin()._vipComp.visible = false;
      }
      
      private function vipHandler(param1:MouseEvent) : void
      {
         if(this.buyType == 3)
         {
            return;
         }
         this.buyType = 3;
         var _loc2_:Object = this.shopInfo.vipexchange;
         this.updateVip(_loc2_);
         this.preferenceWin()._dayComp.visible = false;
         this.preferenceWin().dayBtn.isCheck = false;
         this.preferenceWin().lvlBtn.isCheck = false;
         this.preferenceWin().vipBtn.isCheck = true;
         this.preferenceWin()._lvlComp.visible = false;
         this.preferenceWin()._vipComp.visible = true;
      }
      
      public function preferenceWin() : PreferenceShopWindow
      {
         return this.viewComponent as PreferenceShopWindow;
      }
      
      private function showHandler(param1:Object = null) : void
      {
         sendNotification(NoticeConst.CS_GET_PREFRENCE_ITEMINFO);
         this.timer = new Timer(0);
         this.timer.addEventListener(TimerEvent.TIMER,this.timerrun);
      }
      
      public function timerrun(param1:Event) : void
      {
         this.timer.stop();
         this.timer.delay = this.getNextTime();
         this.timer.start();
         sendNotification(NoticeConst.CS_GET_PREFRENCE_ITEMINFO);
      }
      
      private function getNextTime() : Number
      {
         var _loc1_:Date = null;
         var _loc2_:int = int(XmlManager.preferenceShopXML.children().attribute("refreshtime"));
         if(TimeManager.getInstance().getHour() < _loc2_)
         {
            _loc1_ = new Date(TimeManager.getInstance().getYear(),TimeManager.getInstance().getMonth(),TimeManager.getInstance().getDate(),_loc2_);
         }
         else
         {
            _loc1_ = new Date(TimeManager.getInstance().getYear(),TimeManager.getInstance().getMonth(),TimeManager.getInstance().getDate(),_loc2_);
            _loc1_.time += 24 * 60 * 60 * 1000;
         }
         _loc1_.time += 1000;
         return _loc1_.time - TimeManager.getInstance().getTime();
      }
      
      public function startTimer() : void
      {
         if(this.isRun)
         {
            return;
         }
         this.isRun = true;
         this.timer.delay = this.getNextTime();
         this.timer.start();
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_GET_PREFRENCE_ITEMINFO,NoticeConst.PREFRENCE_SHOP_BUY_NOTICE];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:Object = null;
         switch(param1.getName())
         {
            case NoticeConst.SC_GET_PREFRENCE_ITEMINFO:
               this.shopInfo = param1.getBody();
               _loc2_ = this.shopInfo.dayexchange;
               _loc3_ = int(this.shopInfo.day_refresh);
               this.updateDay(_loc3_,_loc2_);
               this.startTimer();
               break;
            case NoticeConst.PREFRENCE_SHOP_BUY_NOTICE:
               _loc4_ = param1.getBody();
               this.buyHandler(_loc4_.id,_loc4_.index,_loc4_.level,_loc4_.cost,_loc4_.button,_loc4_.itemid,_loc4_.itemNm);
         }
      }
      
      private function updateVip(param1:Object) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:* = undefined;
         var _loc8_:int = 0;
         var _loc9_:Object = null;
         var _loc2_:Array = [];
         for(_loc3_ in param1)
         {
            _loc6_ = [];
            for(_loc7_ in param1[_loc3_])
            {
               _loc6_.push(int(_loc7_));
            }
            _loc8_ = int(_loc3_);
            _loc9_ = new Object();
            _loc9_.id = _loc8_;
            _loc9_.value = _loc6_;
            _loc2_.push(_loc9_);
         }
         _loc4_ = [];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_.push(_loc2_[_loc5_].id);
            _loc5_++;
         }
         this.preferenceWin()._vipComp.setData(_loc2_,_loc4_);
      }
      
      private function updateLvl(param1:Object) : void
      {
         var _loc3_:* = undefined;
         var _loc4_:Array = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:* = undefined;
         var _loc8_:int = 0;
         var _loc9_:Object = null;
         var _loc2_:Array = [];
         for(_loc3_ in param1)
         {
            _loc6_ = [];
            for(_loc7_ in param1[_loc3_])
            {
               _loc6_.push(int(_loc7_));
            }
            _loc8_ = int(_loc3_);
            _loc9_ = new Object();
            _loc9_.id = _loc8_;
            _loc9_.value = _loc6_;
            _loc2_.push(_loc9_);
         }
         _loc4_ = [];
         _loc5_ = 0;
         while(_loc5_ < _loc2_.length)
         {
            _loc4_.push(_loc2_[_loc5_].id);
            _loc5_++;
         }
         this.preferenceWin()._lvlComp.setData(_loc2_,_loc4_);
      }
      
      private function updateDay(param1:int, param2:Object) : void
      {
         var _loc4_:* = undefined;
         var _loc3_:Array = [];
         for(_loc4_ in param2)
         {
            _loc3_.push(int(_loc4_));
         }
         this.closeJude();
         if(this.preferenceWin()._dayComp == null)
         {
            return;
         }
         this.preferenceWin()._dayComp.setData(param1,_loc3_);
      }
      
      private function closeJude() : void
      {
         if(this.preferenceWin())
         {
            if(this.preferenceWin()._dayComp != null)
            {
               return;
            }
            return;
         }
      }
      
      private function buyHandler(param1:int, param2:int, param3:int, param4:int, param5:SingleItem, param6:int, param7:int) : void
      {
         var itemName:String;
         var awardId:int = param1;
         var itemIndex:int = param2;
         var lv:int = param3;
         var cost:int = param4;
         var button:SingleItem = param5;
         var itemId:int = param6;
         var itemNum:int = param7;
         var _confirmPOP:Function = function(param1:String, param2:String, param3:int, param4:String = ""):void
         {
            var pop:ConfirmSwitchShowWindow = null;
            var dt:Array = null;
            var _check:Function = null;
            var _confirmCallback:Function = null;
            var popTXT:String = param1;
            var note:String = param2;
            var node:int = param3;
            var onlyName:String = param4;
            _check = function():void
            {
               dt = MainData.getInstance().closeGoldNoticeData.setCloseGoldNotic(node,(pop.cbAlertAgain as SwitchButton).isCheck);
               sendNotification(NoticeConst.CS_SET_COSTNOTICE,dt);
            };
            _confirmCallback = function():void
            {
               if(buyType == 2)
               {
                  if(MainData.getInstance().groupData.roleModle.level < lv)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("preferenceshop.9"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  button.buyBtn.enabled = false;
                  button.buyBtn.text = Globalization.getString("guildChallenge.38");
               }
               else if(buyType == 3)
               {
                  if(MainData.getInstance().userData.vip < lv)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("preferenceshop.8"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  button.buyBtn.enabled = false;
                  button.buyBtn.text = Globalization.getString("guildChallenge.38");
               }
               else
               {
                  button.buyBtn.enabled = false;
                  button.buyBtn.text = Globalization.getString("guildChallenge.38");
               }
               sendNotification(note,{
                  "type":buyType,
                  "id":awardId,
                  "index":itemIndex,
                  "itemCost":cost
               });
            };
            pop = PopUpCenter.confirmSwitchShowWin(getViewComponent() as UISprite,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
            (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
         };
         var bagData:BagData = MainData.getInstance().bagData.userBag;
         var cheArr:Array = [];
         var ob:Object = new Object();
         ob.itemTempId = itemId;
         ob.num = itemNum;
         cheArr.push(ob);
         itemName = button.itemNameLb.text;
         if(bagData.checkBagIsFull(cheArr))
         {
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("preferenceshop.4"),
               "textFormat":TextFormatLib.format_0xFF0000_12px
            });
            return;
         }
         if(this.buyType == 2)
         {
            if(MainData.getInstance().groupData.roleModle.level < lv)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("preferenceshop.9"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         else if(this.buyType == 3)
         {
            if(MainData.getInstance().userData.vip < lv)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("preferenceshop.8"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
         }
         if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_PREFERENCE_SHOP))
         {
            if(this.buyType == 2)
            {
               if(MainData.getInstance().groupData.roleModle.level < lv)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("preferenceshop.9"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               button.buyBtn.enabled = false;
               button.buyBtn.text = Globalization.getString("guildChallenge.38");
            }
            else if(this.buyType == 3)
            {
               if(MainData.getInstance().userData.vip < lv)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("preferenceshop.8"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
               button.buyBtn.enabled = false;
               button.buyBtn.text = Globalization.getString("guildChallenge.38");
            }
            else
            {
               button.buyBtn.enabled = false;
               button.buyBtn.text = Globalization.getString("guildChallenge.38");
            }
            sendNotification(NoticeConst.CS_BUY_PREFRENCE_SHOP_ITEM,{
               "type":this.buyType,
               "id":awardId,
               "index":itemIndex,
               "itemCost":cost
            });
            return;
         }
         _confirmPOP(StringUtil.substitute(Globalization.getString("preferenceshop.3"),cost,itemName) + "*" + itemNum + "？",NoticeConst.CS_BUY_PREFRENCE_SHOP_ITEM,CloseNoticeFuncNode.NODE_PREFERENCE_SHOP,NoticeConst.CS_BUY_PREFRENCE_SHOP_ITEM);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_GET_PREFRENCE_ITEMINFO,PreferenceShopCommand);
         facade.registerCommand(NoticeConst.CS_BUY_PREFRENCE_SHOP_ITEM,PreferenceShopCommand);
         facade.registerProxy(new PreferenceShopProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeProxy(PreferenceShopProxy.NAME);
         facade.removeCommand(NoticeConst.CS_GET_PREFRENCE_ITEMINFO);
         facade.removeCommand(NoticeConst.CS_BUY_PREFRENCE_SHOP_ITEM);
      }
   }
}

