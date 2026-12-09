package worldShop.mediator
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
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
   import util.Globalization;
   import worldShop.command.StrongWorldShopCommand;
   import worldShop.proxy.StrongWorldShopProxy;
   import worldShop.view.StrongShopBuyWin;
   import worldShop.view.StrongWorldShopWin;
   
   public class StrongWorldShopMediator extends PirateMediator
   {
      
      public static const NAME:String = "StrongWorldShopMediator";
      
      private var strongShop:StrongWorldShopWin;
      
      private var goldNumArr:Array = [];
      
      private var goldNumCostArr:Array = [];
      
      private var goldDayMaxNum:int;
      
      private var usedGoldNum:int;
      
      private var xmlGoldFreeNum:int;
      
      private var maxGoldNum:int;
      
      public function StrongWorldShopMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.strongShop = this.viewComponent as StrongWorldShopWin;
         this.strongShop.showHander = this.showHandler;
         this.strongShop.refreshButton.addEventListener(MouseEvent.CLICK,this.refreshHandler);
         this.getCostGoldArr();
      }
      
      private function showHandler(param1:Object) : void
      {
         sendNotification(NoticeConst.CS_STRONG_WORLD_SHOP_GETINGO);
      }
      
      private function refreshHandler(param1:MouseEvent) : void
      {
         var _confirmPOP:Function;
         var cost:int = 0;
         var e:MouseEvent = param1;
         if(this.strongShop.freeNum <= 0)
         {
            if(this.strongShop.goldNum == 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("talks.1"),
                  "textFormat":TextFormatLib.format_0xFF0000_12px
               });
               return;
            }
            if(this.usedGoldNum >= this.goldDayMaxNum)
            {
               cost = int(this.goldNumCostArr[this.goldDayMaxNum - 1]);
            }
            else
            {
               cost = int(this.goldNumCostArr[this.usedGoldNum]);
            }
            if(MainData.getInstance().userData.gold_num < cost)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("Gl.25"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_STRONG_WORLD_SHOP_REFRESH))
            {
               sendNotification(NoticeConst.CS_STRONG_WORLD_SHOP_REFRESH,{
                  "type":2,
                  "gold":cost
               });
            }
            else
            {
               _confirmPOP = function(param1:String, param2:String, param3:int, param4:String = ""):void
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
                     sendNotification(NoticeConst.CS_STRONG_WORLD_SHOP_REFRESH,{
                        "type":2,
                        "gold":cost
                     });
                  };
                  pop = PopUpCenter.confirmSwitchShowWin(getViewComponent() as UISprite,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
                  (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
               };
               _confirmPOP(StringUtil.substitute(Globalization.getString("unionShop.39"),cost),"",CloseNoticeFuncNode.NODE_STRONG_WORLD_SHOP_REFRESH);
            }
         }
         else
         {
            sendNotification(NoticeConst.CS_STRONG_WORLD_SHOP_REFRESH,{
               "type":1,
               "gold":cost
            });
         }
      }
      
      private function getCostGoldArr() : void
      {
         var _loc4_:Array = null;
         var _loc1_:String = XmlManager.strongWorldShopXml.children()[0].attribute("refreshGold");
         var _loc2_:Array = _loc1_.split(",");
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = String(_loc2_[_loc3_]).split("|");
            this.goldNumArr.push(_loc4_[0]);
            this.goldNumCostArr.push(_loc4_[1]);
            _loc3_++;
         }
         this.goldDayMaxNum = this.goldNumArr[this.goldNumArr.length - 1];
      }
      
      private function buyItemHandler(param1:Object) : void
      {
         if(PopUpCenter.containsWin(StrongShopBuyWin.NAME))
         {
            PopUpCenter.removePopUp(StrongShopBuyWin.NAME);
         }
         var _loc2_:StrongShopBuyWin = new StrongShopBuyWin();
         _loc2_.updateData(param1,this.strongShop.pointNum);
         PopUpCenter.addPopUp(StrongShopBuyWin.NAME,_loc2_,true,true);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_STRONG_WORLD_SHOP_GETINGO,NoticeConst.SC_STRONG_WORLD_SHOP_REFRESH,NoticeConst.TO_TELL_STRONG_SHOP_BUY,NoticeConst.TO_BUY_STRONG_SHOP_INFO,NoticeConst.SC_STRONG_WORLD_SHOP_BUYITEM];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:Object = null;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:Object = null;
         _loc2_ = param1.getBody();
         switch(param1.getName())
         {
            case NoticeConst.TO_TELL_STRONG_SHOP_BUY:
               this.buyItemHandler(_loc2_);
               break;
            case NoticeConst.SC_STRONG_WORLD_SHOP_GETINGO:
               this.refreshUIAndData(_loc2_);
               break;
            case NoticeConst.TO_BUY_STRONG_SHOP_INFO:
               _loc3_ = int(_loc2_.itNum);
               _loc4_ = int(_loc2_.singleP);
               _loc5_ = _loc4_ * _loc3_;
               if(this.strongShop.pointNum < _loc5_)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("StrongWorldFight.22"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               _loc6_ = [];
               _loc7_ = new Object();
               _loc7_.itemTempId = _loc2_.itid;
               _loc7_.num = int(_loc2_.itNum);
               _loc6_.push(_loc7_);
               if(MainData.getInstance().bagData.userBag.checkBagIsFull(_loc6_))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("preferenceshop.4"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               sendNotification(NoticeConst.CS_STRONG_WORLD_SHOP_BUYITEM,_loc2_);
               break;
            case NoticeConst.SC_STRONG_WORLD_SHOP_BUYITEM:
               this.strongShop.setShopInfo(_loc2_.dt.shopitems);
               this.strongShop.pointNum -= _loc2_.costP;
               this.strongShop.refreshNum();
               break;
            case NoticeConst.SC_STRONG_WORLD_SHOP_REFRESH:
               this.refreshUIAndData(_loc2_);
         }
      }
      
      private function refreshUIAndData(param1:Object) : void
      {
         this.xmlGoldFreeNum = int(XmlManager.strongWorldShopXml.children()[0].attribute("refreshGoldNum"));
         this.strongShop.freeNum = int(param1.re_free_times);
         this.strongShop.goldNum = int(param1.gold_times);
         this.strongShop.pointNum = int(param1.money);
         if(param1.hasOwnProperty("va_info"))
         {
            this.strongShop.setShopInfo(param1.va_info.shopitems);
         }
         else
         {
            this.strongShop.setShopInfo(param1.shopitems);
         }
         this.usedGoldNum = Math.abs(this.xmlGoldFreeNum - this.strongShop.goldNum);
         this.strongShop.refreshNum();
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_STRONG_WORLD_SHOP_GETINGO,StrongWorldShopCommand);
         facade.registerCommand(NoticeConst.CS_STRONG_WORLD_SHOP_REFRESH,StrongWorldShopCommand);
         facade.registerCommand(NoticeConst.CS_STRONG_WORLD_SHOP_BUYITEM,StrongWorldShopCommand);
         facade.registerProxy(new StrongWorldShopProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_STRONG_WORLD_SHOP_GETINGO);
         facade.removeCommand(NoticeConst.CS_STRONG_WORLD_SHOP_REFRESH);
         facade.removeCommand(NoticeConst.CS_STRONG_WORLD_SHOP_BUYITEM);
         facade.removeProxy(StrongWorldShopProxy.NAME);
      }
   }
}

