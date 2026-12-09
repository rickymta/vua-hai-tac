package union.mediators
{
   import flash.events.MouseEvent;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.data.closeNoticeData.CloseNoticeFuncNode;
   import game.items.ItemManager;
   import game.items.framework.items.Item;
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
   import union.command.UnionShopCommand;
   import union.proxy.UnionShopProxy;
   import union.view.TotalBuildWin;
   import union.view.UnionShopView;
   import union.view.component.UnionShopBuildWin;
   import union.view.component.UnionShopBuyWin;
   import union.view.component.UnionShopItemBuildWin;
   import util.Globalization;
   
   public class UnionShopMediator extends PirateMediator
   {
      
      public static const NAME:String = "UnionShopMediator";
      
      private var unionShop:UnionShopView;
      
      private var bellyObj:Object;
      
      private var goldObj:Object;
      
      private var bellyDonateNum:int;
      
      private var goldDonateNum:int;
      
      private var goldFreshNum:int;
      
      private var freeFreshNum:int;
      
      private var curUnionLv:int;
      
      private var itemDonateWin:UnionShopItemBuildWin;
      
      public function UnionShopMediator(param1:Object = null)
      {
         super(NAME,param1);
         this.unionShop = this.viewComponent as UnionShopView;
         this.unionShop.bellyBuildBtn.addEventListener(MouseEvent.CLICK,this.bellyBuildHandler);
         this.unionShop.goldBuildBtn.addEventListener(MouseEvent.CLICK,this.goldBuildHandler);
         this.unionShop.itemBuildBtn.addEventListener(MouseEvent.CLICK,this.itemBuildHandler);
      }
      
      private function bellyBuildHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(UnionShopBuildWin.NAME))
         {
            PopUpCenter.removePopUp(UnionShopBuildWin.NAME);
         }
         this.spBellyAddValue();
         var _loc2_:UnionShopBuildWin = new UnionShopBuildWin();
         _loc2_.setData(this.bellyObj,this.bellyDonateNum);
         PopUpCenter.addPopUp(UnionShopBuildWin.NAME,_loc2_,true,true);
      }
      
      private function goldBuildHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(UnionShopBuildWin.NAME))
         {
            PopUpCenter.removePopUp(UnionShopBuildWin.NAME);
         }
         this.spGoldAddValue();
         var _loc2_:UnionShopBuildWin = new UnionShopBuildWin();
         _loc2_.setData(this.goldObj,this.goldDonateNum);
         PopUpCenter.addPopUp(UnionShopBuildWin.NAME,_loc2_,true,true);
      }
      
      private function itemBuildHandler(param1:MouseEvent) : void
      {
         PopUpCenter.addPopUp(TotalBuildWin.NAME,new TotalBuildWin(),true,true);
      }
      
      private function bagItemDataFilter(param1:Item) : Boolean
      {
         if(param1.template.guildContributions > 0)
         {
            return true;
         }
         return false;
      }
      
      private function buyItemHandler(param1:Object) : void
      {
         if(PopUpCenter.containsWin(UnionShopBuyWin.NAME))
         {
            PopUpCenter.removePopUp(UnionShopBuyWin.NAME);
         }
         var _loc2_:UnionShopBuyWin = new UnionShopBuyWin();
         _loc2_.updateData(param1,this.unionShop.unionShopBuildValue);
         PopUpCenter.addPopUp(UnionShopBuyWin.NAME,_loc2_,true,true);
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.TELL_UNION_SHOP_BUY,NoticeConst.SC_UNION_SHOP_BUY_ITEM,NoticeConst.TO_GET_UNIONSHOPINFO,NoticeConst.SC_GET_UNIONSHOPINFO,NoticeConst.BUY_MYSTERY_ITEM_INFO,NoticeConst.TO_GET_MYSTERYSHOP_INFO,NoticeConst.SC_MYSTERY_SHOPINFO,NoticeConst.TELL_MYSTERY_SHOP_BUY,NoticeConst.TO_BUILD_UNIONSHOP,NoticeConst.SC_BUILD_UNIONSHOP,NoticeConst.REFRESH_MYSTERY_SHOP,NoticeConst.TO_BUILD_UNIONSHOP_BYITEM,NoticeConst.SC_BUILD_UNIONSHOP_BYITEM,NoticeConst.UNIONSHOP_BUY_SUCCESS_MYSTERY,NoticeConst.UNION_MYSTERY_SHOP_REFRESH];
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _confirmPOP:Function;
         var data:Object = null;
         var buyNum:int = 0;
         var singlecost:int = 0;
         var needCost:int = 0;
         var curChearr:Array = null;
         var ob:Object = null;
         var data1:Object = null;
         var rf:Boolean = false;
         var curSingPrice:int = 0;
         var curNum:int = 0;
         var itemId:int = 0;
         var cost:int = 0;
         var itema:* = undefined;
         var cheArr:Array = null;
         var buyob:Object = null;
         var str:String = null;
         var curObj:Object = null;
         var notification:INotification = param1;
         data = notification.getBody();
         switch(notification.getName())
         {
            case NoticeConst.TELL_UNION_SHOP_BUY:
               this.buyItemHandler(data);
               break;
            case NoticeConst.SC_UNION_SHOP_BUY_ITEM:
               this.unionShop.setInfo(data.itemList);
               this.unionShop.unionShopBuildValue = int(data.buildNum);
               this.unionShop.buildNumUpdata();
               break;
            case NoticeConst.TO_GET_UNIONSHOPINFO:
               sendNotification(NoticeConst.CS_GET_UNIONSHOPINFO);
               break;
            case NoticeConst.SC_GET_UNIONSHOPINFO:
               this.unionShop.setInfo(data.itemList);
               break;
            case NoticeConst.BUY_MYSTERY_ITEM_INFO:
               buyNum = int(data.itNum);
               singlecost = int(data.singleP);
               needCost = singlecost * buyNum;
               if(this.unionShop.unionShopBuildValue < needCost)
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("unionShop.14"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               curChearr = [];
               ob = new Object();
               ob.itemTempId = data.itid;
               ob.num = int(data.itNum);
               curChearr.push(ob);
               if(MainData.getInstance().bagData.userBag.checkBagIsFull(curChearr))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("preferenceshop.4"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               sendNotification(NoticeConst.CS_UNION_SHOP_BUY_ITEM,data);
               break;
            case NoticeConst.TO_GET_MYSTERYSHOP_INFO:
               sendNotification(NoticeConst.CS_MYSTERY_SHOPINFO);
               break;
            case NoticeConst.SC_MYSTERY_SHOPINFO:
               data1 = data.dt;
               rf = Boolean(data.refresh);
               if(!rf)
               {
                  this.unionShop.initUI();
               }
               this.unionShop.unionShopBuildValue = int(data1.buildNum);
               this.refreshItemNumAll(data1);
               this.curUnionLv = int(data1.guildLevel);
               this.unionShop.refreshUI(data1);
               break;
            case NoticeConst.TELL_MYSTERY_SHOP_BUY:
               curSingPrice = int(data.singlePrice);
               curNum = int(data.sellNum);
               itemId = int(data.itemId);
               cost = curNum * curSingPrice;
               itema = ItemManager.getInstance().getItemTemplate(String(itemId));
               cheArr = [];
               buyob = new Object();
               buyob.itemTempId = itema.id;
               buyob.num = curNum;
               cheArr.push(buyob);
               if(MainData.getInstance().bagData.userBag.checkBagIsFull(cheArr))
               {
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("preferenceshop.4"),
                     "textFormat":TextFormatLib.format_0xFF0000_12px
                  });
                  return;
               }
               str = StringUtil.substitute(Globalization.getString("unionShop.13"),cost,itema.name,curNum);
               curObj = new Object();
               curObj.itid = itemId;
               curObj.itNum = curNum;
               curObj.itType = 2;
               PopUpCenter.confirmWin(str,function okHandler():void
               {
                  if(unionShop.unionShopBuildValue < cost)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("unionShop.14"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     return;
                  }
                  sendNotification(NoticeConst.CS_UNION_SHOP_BUY_ITEM,curObj);
               },null,0,true);
               break;
            case NoticeConst.TO_BUILD_UNIONSHOP:
               sendNotification(NoticeConst.CS_BUILD_UNIONSHOP,{
                  "dt":data,
                  "curLv":this.curUnionLv
               });
               break;
            case NoticeConst.SC_BUILD_UNIONSHOP:
               this.bellyDonateNum = int(data.bellyBuild);
               this.goldDonateNum = int(data.goldBuild);
               this.curUnionLv = int(data.guildLevel);
               this.unionShop.unionShopBuildValue = int(data.buildNum);
               this.unionShop.buildNumUpdata();
               this.unionShop.buildExpUpdata(data);
               break;
            case NoticeConst.REFRESH_MYSTERY_SHOP:
               if(this.freeFreshNum == 0)
               {
                  if(this.goldFreshNum == 0)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("talks.1"),
                        "textFormat":TextFormatLib.format_0xFF0000_12px
                     });
                     return;
                  }
                  cost = int(XmlManager.unionShopXml.children()[0].attribute("refresh_cost"));
                  if(MainData.getInstance().userData.gold_num < cost)
                  {
                     sendNotification(NoticeConst.POP_TEXT_TIPS,{
                        "text":Globalization.getString("Gl.25"),
                        "textFormat":TextFormatLib.format_0xFF0000_14px
                     });
                     return;
                  }
                  if(MainData.getInstance().closeGoldNoticeData.isCloseGoldNotice(CloseNoticeFuncNode.NODE_UNION_SHOP_REFRESH))
                  {
                     sendNotification(NoticeConst.CS_REFRESH_MYSTERY_SHOP);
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
                           sendNotification(NoticeConst.CS_REFRESH_MYSTERY_SHOP);
                        };
                        pop = PopUpCenter.confirmSwitchShowWin(getViewComponent() as UISprite,onlyName,popTXT + "\r\n",_confirmCallback,null,0,true);
                        (pop.cbAlertAgain as SwitchButton).addEventListener(ButtonEvent.Button_Update,_check);
                     };
                     _confirmPOP(StringUtil.substitute(Globalization.getString("unionShop.39"),cost),NoticeConst.REFRESH_MYSTERY_SHOP,CloseNoticeFuncNode.NODE_UNION_SHOP_REFRESH);
                  }
               }
               else
               {
                  sendNotification(NoticeConst.CS_REFRESH_MYSTERY_SHOP);
               }
               break;
            case NoticeConst.TO_BUILD_UNIONSHOP_BYITEM:
               sendNotification(NoticeConst.CS_BUILD_UNIONSHOP_BYITEM,{
                  "dt":data,
                  "perValue":this.unionShop.unionShopBuildValue,
                  "ulevel":this.curUnionLv
               });
               break;
            case NoticeConst.SC_BUILD_UNIONSHOP_BYITEM:
               if(PopUpCenter.containsWin(TotalBuildWin.NAME))
               {
                  PopUpCenter.removePopUp(TotalBuildWin.NAME);
               }
               this.unionShop.unionShopBuildValue = int(data.buildNum);
               this.unionShop.buildNumUpdata();
               this.unionShop.buildExpUpdata(data);
               this.curUnionLv = int(data.guildLevel);
               break;
            case NoticeConst.UNIONSHOP_BUY_SUCCESS_MYSTERY:
               if(data.buildNum >= 0)
               {
                  this.unionShop.unionShopBuildValue = int(data.buildNum);
                  this.unionShop.buildNumUpdata();
               }
               this.unionShop.setMysteryInfo(data.itemList);
               break;
            case NoticeConst.UNION_MYSTERY_SHOP_REFRESH:
               this.unionShop.setMysteryInfo(data.itemList);
               this.goldFreshNum = int(data.goldTime);
               this.freeFreshNum = int(data.freeTime);
               this.unionShop.mysteryShopComp.bellyFreeRefreshLb.text = StringUtil.substitute(Globalization.getString("unionShop.20"),this.freeFreshNum);
               this.unionShop.mysteryShopComp.goldFreeFefreshLb.text = StringUtil.substitute(Globalization.getString("unionShop.21"),this.goldFreshNum);
         }
      }
      
      private function refreshItemNumAll(param1:Object) : void
      {
         this.unionShop.setMysteryInfo(param1.itemList);
         this.bellyDonateNum = int(param1.bellyBuild);
         this.goldDonateNum = int(param1.goldBuild);
         this.goldFreshNum = int(param1.goldTime);
         this.freeFreshNum = int(param1.freeTime);
         this.unionShop.mysteryShopComp.bellyFreeRefreshLb.text = StringUtil.substitute(Globalization.getString("unionShop.20"),this.freeFreshNum);
         this.unionShop.mysteryShopComp.goldFreeFefreshLb.text = StringUtil.substitute(Globalization.getString("unionShop.21"),this.goldFreshNum);
      }
      
      private function spBellyAddValue() : void
      {
         var _loc1_:String = XmlManager.unionShopXml.children()[0].attribute("ContributeCost");
         var _loc2_:Array = _loc1_.split(",");
         this.bellyObj = new Object();
         var _loc3_:Array = String(_loc2_[0]).split("|");
         this.bellyObj.type = int(_loc3_[0]);
         this.bellyObj.cost = Number(_loc3_[1]);
         this.bellyObj.num = int(_loc3_[2]);
         this.bellyObj.ownExp = int(_loc3_[3]);
         this.bellyObj.shopExp = int(_loc3_[4]);
      }
      
      private function spGoldAddValue() : void
      {
         var _loc1_:String = XmlManager.unionShopXml.children()[0].attribute("ContributeCost");
         var _loc2_:Array = _loc1_.split(",");
         this.goldObj = new Object();
         var _loc3_:Array = String(_loc2_[1]).split("|");
         this.goldObj.type = int(_loc3_[0]);
         this.goldObj.cost = Number(_loc3_[1]);
         this.goldObj.num = int(_loc3_[2]);
         this.goldObj.ownExp = int(_loc3_[3]);
         this.goldObj.shopExp = int(_loc3_[4]);
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_UNION_SHOP_BUY_ITEM,UnionShopCommand);
         facade.registerCommand(NoticeConst.CS_GET_UNIONSHOPINFO,UnionShopCommand);
         facade.registerCommand(NoticeConst.CS_MYSTERY_SHOPINFO,UnionShopCommand);
         facade.registerCommand(NoticeConst.CS_BUILD_UNIONSHOP,UnionShopCommand);
         facade.registerCommand(NoticeConst.CS_REFRESH_MYSTERY_SHOP,UnionShopCommand);
         facade.registerCommand(NoticeConst.CS_BUILD_UNIONSHOP_BYITEM,UnionShopCommand);
         facade.registerProxy(new UnionShopProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_UNION_SHOP_BUY_ITEM);
         facade.removeCommand(NoticeConst.CS_GET_UNIONSHOPINFO);
         facade.removeCommand(NoticeConst.CS_MYSTERY_SHOPINFO);
         facade.removeCommand(NoticeConst.CS_BUILD_UNIONSHOP);
         facade.removeCommand(NoticeConst.CS_REFRESH_MYSTERY_SHOP);
         facade.removeCommand(NoticeConst.CS_BUILD_UNIONSHOP_BYITEM);
         facade.removeProxy(UnionShopProxy.NAME);
      }
   }
}

