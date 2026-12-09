package splitEquip.mediator
{
   import flash.events.DataEvent;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.events.TimerEvent;
   import flash.geom.Point;
   import flash.utils.Timer;
   import game.data.MainData;
   import game.data.PirateMediator;
   import game.events.BaseEvent;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.DirectUse;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Fragment;
   import game.items.framework.items.Item;
   import game.items.framework.items.MountsItem;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_BaseItem;
   import game.items.framework.templates.Template_DevilFruit;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_GoodWill;
   import game.items.framework.templates.Template_Mounts;
   import game.manager.XmlManager;
   import game.modules.CommonProxy;
   import game.modules.chat.msgInfo.MessageReceive;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import org.puremvc.as3.interfaces.INotification;
   import splitEquip.commands.ChangeOtherItemCommand;
   import splitEquip.commands.GetExchangeItemInfoCommand;
   import splitEquip.commands.ReceiveChangeItemCommand;
   import splitEquip.proxy.SplitEquipProxy;
   import splitEquip.view.AutoSplitEquipWin;
   import splitEquip.view.SplitEquipWin;
   import util.Globalization;
   
   public class SplitEquipMediator extends PirateMediator
   {
      
      public static const NAME:String = "splitEquip.mediator.SplitEquipMediator";
      
      public static const SET_AUTOSPLIT_INFO:String = "autoSplitItem";
      
      private var _filters:Array = [];
      
      private var bagList:Array = [];
      
      private var hasGemArr:Array = [];
      
      private var bagNoArr:Array = [];
      
      private var delayTimer:Timer;
      
      public function SplitEquipMediator(param1:Object = null)
      {
         super(NAME,param1);
         SplitEquipWin(param1).showHander = this.showHandler;
         SplitEquipWin(param1).closeHander = this.closeHander;
         SplitEquipWin(param1).addEventListener(SplitEquipWin.CHANGEFRIENDITEM,this.changeItemHandler);
         SplitEquipWin(param1).addEventListener(SplitEquipWin.RECEIVECHANGEITEM,this.receiveItemHandler);
         SplitEquipWin(param1).ui.mainslot.addEventListener(DataEvent.DATA,this.dragItemExchange);
         SplitEquipWin(param1).ui.btn_autoSplit.addEventListener(MouseEvent.CLICK,this.autoSplitHandler);
      }
      
      private function autoSplitHandler(param1:MouseEvent) : void
      {
         this._filters = CommonProxy(facade.retrieveProxy(CommonProxy.NAME)).userConfigDic[SET_AUTOSPLIT_INFO];
         this._filters = this._filters == null ? [] : this._filters;
         var _loc2_:AutoSplitEquipWin = new AutoSplitEquipWin(this._filters);
         _loc2_.addEventListener("ExchangeEvent",this.autoExchangeHandler);
         PopUpCenter.addPopUp(AutoSplitEquipWin.NAME,_loc2_,true,true);
      }
      
      private function autoExchangeHandler(param1:BaseEvent) : void
      {
         var _loc2_:int = 0;
         this._filters = param1.data as Array;
         this.bagList = this.filterAutoSplitEquip();
         if(this.bagList)
         {
            _loc2_ = 0;
            while(_loc2_ < this.bagList.length)
            {
               if(this.bagList[_loc2_] is Equipment)
               {
                  if(this.bagList[_loc2_].arm_enchanse.length > 0)
                  {
                     this.hasGemArr.push(this.bagList[_loc2_]);
                  }
                  else
                  {
                     this.bagNoArr.push(this.bagList[_loc2_]);
                  }
               }
               else
               {
                  this.bagNoArr.push(this.bagList[_loc2_]);
               }
               _loc2_++;
            }
         }
         if(this.bagNoArr == null || this.bagNoArr.length == 0)
         {
            if(this.hasGemArr.length > 0)
            {
               sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("split.19"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px
               });
               return;
            }
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("split.18"),
               "textFormat":TextFormatLib.format_0xFF0000_14px
            });
            return;
         }
         sendNotification(NoticeConst.SAVE_USER_CONFIG,{
            "key":SET_AUTOSPLIT_INFO,
            "value":this._filters
         });
      }
      
      private function filterAutoSplitEquip() : Array
      {
         return MainData.getInstance().bagData.userBag.getItemsByCondition(this.conditionFun);
      }
      
      private function conditionFun(param1:Item) : Boolean
      {
         var _loc2_:Boolean = param1 is Equipment && Boolean(Equipment(param1).canSplit()) || param1 is Fragment && Boolean(Fragment(param1).canSplit());
         return _loc2_ && this._filters.indexOf(param1.quality) != -1;
      }
      
      private function dragItemExchange(param1:DataEvent) : void
      {
         var _loc2_:int = int(param1.data.split("_")[0]);
         var _loc3_:Item = MainData.getInstance().bagData.userBag.getGridByIndex(_loc2_);
         SplitEquipWin(viewComponent).setExchangeItem(_loc3_,_loc3_.item_num);
      }
      
      private function receiveItemHandler(param1:Event) : void
      {
         var _loc2_:Point = null;
         if(MainData.getInstance().bagData.userBag.getLastGridsNum() < SplitEquipWin(viewComponent).ui.num)
         {
            this.stopAutoSplit(null);
            _loc2_ = new Point(viewComponent.x + viewComponent.width / 4,viewComponent.y + viewComponent.height / 3);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("split.1"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "point":_loc2_
            });
            PopUpCenter.removePopUp(AutoSplitEquipWin.NAME);
            return;
         }
         sendNotification(NoticeConst.CS_RECEIVECHANGE_FRIENDITEM);
      }
      
      private function changeItemHandler(param1:BaseEvent) : void
      {
         var _loc2_:Item = Item(param1.data);
         this.changeItem(_loc2_);
      }
      
      private function changeItem(param1:Item) : void
      {
         var splitId:int = 0;
         var p:Point = null;
         var it:Item = param1;
         var need_yueli:int = 0;
         if(it is TreasureItem)
         {
            need_yueli = it.item_num * TreasureItem(it).yueli;
         }
         else if(it is FashionDress)
         {
            need_yueli = int(SplitEquipWin(viewComponent).ui.txt_yueli.text);
         }
         else if(it is MountsItem)
         {
            need_yueli = int(Template_Mounts(it.template).split_getDecorationCrystal[0] * MountsItem(it).item_num);
         }
         else if(it is DirectUse)
         {
            need_yueli = int(Template_DirectUse(it.template).split_CostexpGetbellyGetcrystal[0] * DirectUse(it).item_num);
         }
         else if(it is DevilFruit)
         {
            need_yueli = int(Template_DevilFruit(it.template).decompose_need_prestige[1]);
         }
         else if(it is PartnerDress)
         {
            need_yueli = int(SplitEquipWin(viewComponent).ui.txt_yueli.text);
         }
         else
         {
            splitId = int(Object(it.template).splitID);
            need_yueli = it.item_num * int(XmlManager.duihuan.children().(@id == splitId).@yueli);
         }
         if(need_yueli > MainData.getInstance().userData.experience_num)
         {
            this.stopAutoSplit(null);
            p = new Point(viewComponent.x + viewComponent.width / 3,viewComponent.y + viewComponent.height / 3);
            sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("split.8"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "point":p
            });
            return;
         }
         SplitEquipWin(viewComponent).playExchangeMC();
         sendNotification(NoticeConst.CS_CHANGE_FRIENDITEM,it);
      }
      
      private function closeHander() : void
      {
      }
      
      private function showHandler(param1:Object = null) : void
      {
         sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Open,null,false));
         viewComponent.x = 346;
         viewComponent.y = 112;
         SplitEquipWin(viewComponent).mouseChildren = false;
         SplitEquipWin(viewComponent).mouseEnabled = false;
         SplitEquipWin(viewComponent).ui.clearInfo();
         sendNotification(NoticeConst.CS_GETEXCHANGEINFO);
      }
      
      private function stopAutoSplit(param1:MouseEvent) : void
      {
         param1 && SplitEquipWin(viewComponent).stage.removeEventListener(MouseEvent.CLICK,this.stopAutoSplit);
         var _loc3_:SplitEquipProxy = facade.retrieveProxy(SplitEquipProxy.NAME) as SplitEquipProxy;
         _loc3_.isAuto = false;
         this.delayTimer && this.delayTimer.stop();
         this.delayTimer && this.delayTimer.removeEventListener(TimerEvent.TIMER_COMPLETE,arguments.callee);
         this.delayTimer = null;
         SplitEquipWin(viewComponent).removeAutoChange();
      }
      
      override public function handleNotification(param1:INotification) : void
      {
         var _loc2_:SplitEquipProxy = null;
         var _loc3_:Object = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         var _loc6_:Array = null;
         var _loc7_:Item = null;
         var _loc8_:String = null;
         var _loc9_:String = null;
         var _loc10_:Point = null;
         var _loc11_:Template_GoodWill = null;
         var _loc12_:Template_BaseItem = null;
         var _loc13_:int = 0;
         var _loc14_:Array = null;
         var _loc15_:int = 0;
         var _loc16_:Item = null;
         _loc2_ = facade.retrieveProxy(SplitEquipProxy.NAME) as SplitEquipProxy;
         switch(param1.getName())
         {
            case NoticeConst.SC_CHANGE_FRIENDITEM:
               SplitEquipWin(viewComponent).mouseChildren = true;
               SplitEquipWin(viewComponent).mouseEnabled = true;
               SplitEquipWin(viewComponent).ui.clearInfo();
               _loc3_ = param1.getBody();
               _loc4_ = {};
               if(Boolean(_loc3_) && _loc3_.hasOwnProperty("item"))
               {
                  _loc4_ = _loc3_.items;
               }
               else
               {
                  _loc4_ = _loc3_;
               }
               _loc5_ = SplitEquipWin(viewComponent).ui.setChangeItems(_loc4_);
               SplitEquipWin(viewComponent).canExchange = Boolean(_loc5_ <= 0);
               if(param1.getType() == "showEffect")
               {
                  SplitEquipWin(viewComponent).showGetItemMC(_loc5_);
                  _loc8_ = Globalization.getString("split.9") + "\n";
                  for(_loc9_ in _loc4_)
                  {
                     _loc11_ = ItemManager.getInstance().getItemTemplate(_loc9_) as Template_GoodWill;
                     if(_loc11_ == null)
                     {
                        _loc12_ = ItemManager.getInstance().getItemTemplate(_loc9_) as Template_BaseItem;
                        _loc8_ += "<font color=\'#ffffff\'>" + Globalization.huode + "</font><font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc12_.quality)) + "\'>" + _loc12_.name + "×" + _loc4_[_loc9_] + "</font>\n";
                     }
                     else
                     {
                        _loc8_ += "<font color=\'#ffffff\'>" + Globalization.huode + "</font><font color=\'" + MessageReceive.parseColor(ItemQualityInfo.getQualityColor(_loc11_.quality)) + "\'>" + _loc11_.name + "×" + _loc4_[_loc9_] + "</font>\n";
                     }
                  }
                  if(Boolean(_loc3_) && _loc3_.hasOwnProperty("item"))
                  {
                     _loc13_ = 0;
                     _loc14_ = Template_DevilFruit(_loc3_.item.template).fine_cost_materal;
                     _loc15_ = 0;
                     while(_loc15_ < DevilFruit(_loc3_.item).evo_level)
                     {
                        if(_loc14_.hasOwnProperty(_loc15_))
                        {
                           _loc13_ += int(_loc14_[_loc15_]);
                        }
                        else
                        {
                           _loc13_ += int(_loc14_[_loc14_.length - 1]);
                        }
                        _loc15_++;
                     }
                     if(_loc13_ > 0)
                     {
                        _loc8_ += "<font color=\'#ffffff\'>" + Globalization.huode + "+" + _loc13_ + Globalization.getString("finestrength.7") + "</font>\n";
                     }
                  }
                  _loc10_ = new Point(viewComponent.x + viewComponent.width * 1.2 / 3,viewComponent.y + viewComponent.height / 5);
                  sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":_loc8_,
                     "textFormat":TextFormatLib.format_0x00FF00_14px,
                     "point":_loc10_
                  });
               }
               if(_loc2_.isAuto)
               {
                  this.delayRunFun(500,this.receiveItemHandler,null);
               }
               break;
            case NoticeConst.SC_RECEIVECHANGE_FRIENDITEM:
               SplitEquipWin(viewComponent).canExchange = true;
               _loc6_ = SplitEquipWin(viewComponent).getItemTemps();
               SplitEquipWin(viewComponent).ui.clearInfo();
               if(_loc6_.length)
               {
                  sendNotification(NoticeConst.ITEM_EFFECT_CHIP,{"itemInfo":_loc6_});
               }
               if(_loc2_.isAuto)
               {
                  if(this.bagNoArr.length == 0)
                  {
                     if(this.hasGemArr.length > 0)
                     {
                        sendNotification(NoticeConst.POP_TEXT_TIPS,{
                           "text":Globalization.getString("split.19"),
                           "textFormat":TextFormatLib.format_0xFF0000_14px
                        });
                     }
                     this.stopAutoSplit(null);
                     return;
                  }
                  _loc16_ = this.bagNoArr.pop();
                  SplitEquipWin(viewComponent).setExchangeItem(_loc16_,_loc16_.item_num);
                  this.delayRunFun(500,this.changeItem,_loc16_);
               }
               break;
            case NoticeConst.SET_EXCHANGEITEM:
               _loc7_ = param1.getBody() as Item;
               SplitEquipWin(viewComponent).setExchangeItem(_loc7_,_loc7_.item_num);
               break;
            case NoticeConst.CLEAR_EXCHANGEITEM:
               SplitEquipWin(viewComponent).setExchangeItem(null);
               break;
            case NoticeConst.SC_SET_CONFIG_SAVEINFO:
               if(String(param1.getBody()) != SET_AUTOSPLIT_INFO)
               {
                  break;
               }
               SplitEquipWin(viewComponent).stage.addEventListener(MouseEvent.CLICK,this.stopAutoSplit);
               _loc2_ = facade.retrieveProxy(SplitEquipProxy.NAME) as SplitEquipProxy;
               _loc2_.isAuto = true;
               SplitEquipWin(viewComponent).addAutoChange();
               PopUpCenter.removePopUp(AutoSplitEquipWin.NAME);
               if(!SplitEquipWin(viewComponent).canExchange)
               {
                  this.receiveItemHandler(null);
               }
               else
               {
                  _loc16_ = this.bagNoArr.pop();
                  this.changeItem(_loc16_);
               }
         }
      }
      
      override public function listNotificationInterests() : Array
      {
         return [NoticeConst.SC_CHANGE_FRIENDITEM,NoticeConst.SC_RECEIVECHANGE_FRIENDITEM,NoticeConst.SET_EXCHANGEITEM,NoticeConst.CLEAR_EXCHANGEITEM,NoticeConst.SC_SET_CONFIG_SAVEINFO];
      }
      
      private function delayRunFun(param1:int, param2:Function, param3:*) : void
      {
         var delay:int = param1;
         var fun:Function = param2;
         var data:* = param3;
         this.delayTimer = this.delayTimer || new Timer(delay,1);
         this.delayTimer.reset();
         this.delayTimer.addEventListener(TimerEvent.TIMER_COMPLETE,function timeComplete():void
         {
            delayTimer.stop();
            delayTimer.removeEventListener(TimerEvent.TIMER_COMPLETE,arguments.callee);
            fun && fun(data);
            delayTimer = null;
         });
         this.delayTimer.start();
      }
      
      override public function onRegister() : void
      {
         facade.registerCommand(NoticeConst.CS_CHANGE_FRIENDITEM,ChangeOtherItemCommand);
         facade.registerCommand(NoticeConst.CS_RECEIVECHANGE_FRIENDITEM,ReceiveChangeItemCommand);
         facade.registerCommand(NoticeConst.CS_GETEXCHANGEINFO,GetExchangeItemInfoCommand);
         facade.registerProxy(new SplitEquipProxy());
      }
      
      override public function onRemove() : void
      {
         facade.removeCommand(NoticeConst.CS_CHANGE_FRIENDITEM);
         facade.removeCommand(NoticeConst.CS_RECEIVECHANGE_FRIENDITEM);
         facade.removeCommand(NoticeConst.CS_GETEXCHANGEINFO);
         facade.removeProxy(SplitEquipProxy.NAME);
         this._filters = null;
         this.bagList && (this.bagList.length = 0);
         this.bagList = null;
         this.hasGemArr && (this.hasGemArr.length = 0);
         this.hasGemArr = null;
         this.bagNoArr && (this.bagNoArr.length = 0);
         this.bagNoArr = null;
      }
   }
}

