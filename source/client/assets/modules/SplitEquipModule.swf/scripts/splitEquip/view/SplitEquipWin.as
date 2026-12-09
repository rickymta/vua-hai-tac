package splitEquip.view
{
   import flash.display.DisplayObject;
   import flash.display.MovieClip;
   import flash.events.Event;
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.events.BaseEvent;
   import game.items.framework.items.DevilFruit;
   import game.items.framework.items.DirectUse;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.FashionDress;
   import game.items.framework.items.Fragment;
   import game.items.framework.items.Item;
   import game.items.framework.items.MountsItem;
   import game.items.framework.items.PartnerDress;
   import game.items.framework.items.TreasureItem;
   import game.items.framework.templates.Template_DevilFruit;
   import game.items.framework.templates.Template_DirectUse;
   import game.items.framework.templates.Template_Dress;
   import game.items.framework.templates.Template_Mounts;
   import game.items.framework.templates.Template_PartnerDress;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import splitEquip.mediator.SplitEquipMediator;
   import util.Globalization;
   
   public class SplitEquipWin extends PopUpWindow implements IDropable
   {
      
      public static const CHANGEFRIENDITEM:String = "changeFriendItem";
      
      public static const RECEIVECHANGEITEM:String = "receiveChangeItem";
      
      private var _canExchange:Boolean;
      
      private var changeSkin:UISkin;
      
      public var ui:SplitEquipUI;
      
      private const curW:int = 384;
      
      public function SplitEquipWin()
      {
         super(this.curW,428);
         setTitleImageData(AssetManager.getImgData("exchange_title"));
         this.ui = new SplitEquipUI();
         pane.addChild(this.ui);
         this.ui.btn_desc.addEventListener(MouseEvent.CLICK,this.showDescHandler);
         this.ui.btn_change.addEventListener(MouseEvent.CLICK,this.changeItemHandler);
         this.ui.btn_receive.addEventListener(MouseEvent.CLICK,this.receiveItemHandler);
         AppFacade.instance.registerMediator(new SplitEquipMediator(this));
      }
      
      private static function setArr(param1:String, param2:int, param3:Array) : void
      {
         param3[param2] = param1.split("|");
      }
      
      private function receiveItemHandler(param1:MouseEvent) : void
      {
         dispatchEvent(new Event(RECEIVECHANGEITEM));
      }
      
      private function changeItemHandler(param1:MouseEvent) : void
      {
         if(this.ui.mainslot.slotItem == null)
         {
            return;
         }
         var _loc2_:Item = SlotItem(this.ui.mainslot.slotItem).item;
         dispatchEvent(new BaseEvent(CHANGEFRIENDITEM,_loc2_));
      }
      
      public function addAutoChange() : void
      {
         this.changeSkin = this.changeSkin || UIManager.getUISkin("exchange_autoChanging");
         this.changeSkin.x = 50;
         this.changeSkin.y = 30;
         addChild(this.changeSkin);
      }
      
      public function removeAutoChange() : void
      {
         this.changeSkin && this.changeSkin.parent && removeChild(this.changeSkin);
      }
      
      public function playExchangeMC() : void
      {
         var mc:MovieClip = null;
         mc = AssetManager.getMc("exchange.ExchangeMC");
         mc.x = 177;
         mc.y = 187;
         mc.addEventListener("over",function over():*
         {
            mc.stop();
            mc.parent && mc.parent.removeChild(mc);
         });
         this.ui.mcSp.addChild(mc);
      }
      
      public function showGetItemMC(param1:int) : void
      {
         var mc:MovieClip = null;
         var st:DisplayObject = null;
         var len:int = param1;
         var i:int = 1;
         while(i <= len)
         {
            mc = AssetManager.getMc("exchange.ExchangeItemMC");
            st = this.ui["slot" + i];
            mc.x = st.x + 25;
            mc.y = st.y + 25;
            mc.addEventListener("over",function over():*
            {
               mc.stop();
               mc.parent && mc.parent.removeChild(mc);
            });
            this.ui.addChild(mc);
            i++;
         }
      }
      
      public function getItemTemps() : Array
      {
         var _loc1_:Array = [];
         if(this.ui.slot1.slotItem)
         {
            _loc1_.push({
               "tempId":SlotTemplete(this.ui.slot1.slotItem).tempID,
               "point":this.ui.localToGlobal(new Point(this.ui.slot1.x,this.ui.slot1.y))
            });
         }
         if(this.ui.slot2.slotItem)
         {
            _loc1_.push({
               "tempId":SlotTemplete(this.ui.slot2.slotItem).tempID,
               "point":this.ui.localToGlobal(new Point(this.ui.slot2.x,this.ui.slot2.y))
            });
         }
         if(this.ui.slot3.slotItem)
         {
            _loc1_.push({
               "tempId":SlotTemplete(this.ui.slot3.slotItem).tempID,
               "point":this.ui.localToGlobal(new Point(this.ui.slot3.x,this.ui.slot3.y))
            });
         }
         if(this.ui.slot4.slotItem)
         {
            _loc1_.push({
               "tempId":SlotTemplete(this.ui.slot4.slotItem).tempID,
               "point":this.ui.localToGlobal(new Point(this.ui.slot4.x,this.ui.slot4.y))
            });
         }
         if(this.ui.slot5.slotItem)
         {
            _loc1_.push({
               "tempId":SlotTemplete(this.ui.slot5.slotItem).tempID,
               "point":this.ui.localToGlobal(new Point(this.ui.slot5.x,this.ui.slot5.y))
            });
         }
         return _loc1_;
      }
      
      private function showDescHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(SplitEquipDesc.NAME))
         {
            return;
         }
         var _loc2_:SplitEquipDesc = new SplitEquipDesc();
         PopUpCenter.addPopUp(SplitEquipDesc.NAME,_loc2_,true,true);
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         switch(param1)
         {
            case DragManager.OVER:
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               this.setExchangeItem(SlotItem(param2.data).item);
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
      
      public function setExchangeItem(param1:Item, param2:int = 1) : void
      {
         var p:Point;
         var st:SlotItem = null;
         var isTreasure:Boolean = false;
         var strengthId:int = 0;
         var returnBellyStr:String = null;
         var returnStoneStr:String = null;
         var returnBellyArr:Array = null;
         var returnStoneArr:Array = null;
         var fashionId:int = 0;
         var costYueliStr:String = null;
         var costYueliArr:Array = null;
         var xml:XML = null;
         var costArr:Array = null;
         var i:int = 0;
         var tips:String = null;
         var data:Item = param1;
         var num:int = param2;
         if(data == null)
         {
            this.ui.mainslot.clearInfo();
            this.ui.resetMainSlot();
            return;
         }
         p = new Point(this.x + this.width * 1.2 / 3,this.y + this.height / 3);
         if(!this.canExchange)
         {
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":Globalization.getString("split.2"),
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "point":p
            });
         }
         else if(Boolean(data is Equipment && Equipment(data).canSplit() || data is Fragment && Fragment(data).canSplit() || data is TreasureItem && TreasureItem(data).canSplit || data is FashionDress && FashionDress(data).canSplit || data is MountsItem || data is DirectUse && Template_DirectUse(data.template).use_getMountsDecoration) || Boolean(data is DevilFruit) || data is PartnerDress && Boolean(PartnerDress(data).canSplit))
         {
            if(data is Equipment && Equipment(data).arm_enchanse.length > 0)
            {
               p = new Point(this.x + this.width / 6,this.y + this.height / 3);
               AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                  "text":Globalization.getString("split.19"),
                  "textFormat":TextFormatLib.format_0xFF0000_14px,
                  "point":p
               });
               return;
            }
            if(data is DevilFruit)
            {
               if(int(Template_DevilFruit(data.template).decompose_need_prestige[0]) == 0)
               {
                  AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
                     "text":Globalization.getString("split.29"),
                     "textFormat":TextFormatLib.format_0xFF0000_14px
                  });
                  return;
               }
            }
            st = new SlotItem();
            st.item = data;
            st.num = num;
            this.ui.mainslot.setItem(st,false,true,true,false);
            this.ui.btn_change.enabled = true;
            this.ui.lbl_belly.text = Globalization.getString("sail.19");
            if(data is FashionDress)
            {
               strengthId = int(Template_Dress(data.template).strengthId);
               returnBellyStr = XmlManager.fashionStrength.dress_strength.(@id == strengthId).@returnBelly;
               returnStoneStr = XmlManager.fashionStrength.dress_strength.(@id == strengthId).@returnNum;
               returnBellyArr = returnBellyStr.split(",");
               returnStoneArr = returnStoneStr.split(",");
               returnBellyArr.forEach(setArr);
               returnStoneArr.forEach(setArr);
               this.ui.lbl_fashionStone.text = Globalization.getString("Strengthen.107");
               this.ui.txt_belly.text = String(data.sellNum + int(returnBellyArr[FashionDress(data)._reinforce_level][1]));
               this.ui.txt_fashionStone.text = returnStoneArr[FashionDress(data)._reinforce_level][1];
               this.changeVisible(true);
            }
            else
            {
               this.ui.txt_belly.text = String(data.item_num * data.sellNum);
               this.changeVisible(false);
            }
            if(data is TreasureItem)
            {
               this.ui.txt_yueli.text = String(data.item_num * TreasureItem(data).yueli);
               this.changeVisible(false);
            }
            else if(data is FashionDress)
            {
               fashionId = int(Template_Dress(data.template).strengthId);
               costYueliStr = XmlManager.fashionStrength.dress_strength.(@id == fashionId).@experience;
               costYueliArr = costYueliStr.split(",");
               costYueliArr.forEach(setArr);
               this.ui.txt_yueli.text = String(costYueliArr[FashionDress(data)._reinforce_level][1]);
               this.changeVisible(true);
            }
            else if(data is PartnerDress)
            {
               strengthId = int(Template_PartnerDress(data.template).strengthId);
               xml = XmlManager.fashionStrength.dress_strength.(@id == strengthId)[0];
               returnBellyStr = xml.@returnBelly;
               returnStoneStr = xml.@returnNum;
               returnBellyArr = returnBellyStr.split(",");
               returnStoneArr = returnStoneStr.split(",");
               returnBellyArr.forEach(setArr);
               returnStoneArr.forEach(setArr);
               this.ui.lbl_fashionStone.text = Globalization.getString("Strengthen.171");
               this.ui.txt_belly.text = String(data.sellNum + int(returnBellyArr[PartnerDress(data).reinforce_level][1]));
               this.ui.txt_fashionStone.text = returnStoneArr[PartnerDress(data).reinforce_level][1];
               costYueliStr = xml.@experience;
               costYueliArr = costYueliStr.split(",");
               costYueliArr.forEach(setArr);
               this.ui.txt_yueli.text = String(costYueliArr[PartnerDress(data).reinforce_level][1]);
               this.changeVisible(true);
            }
            else if(data is MountsItem)
            {
               this.ui.txt_yueli.text = (Template_Mounts(data.template).split_getDecorationCrystal[0] * MountsItem(data).item_num).toString();
               this.ui.txt_belly.text = (Template_Mounts(data.template).split_getDecorationCrystal[1] * MountsItem(data).item_num).toString();
               this.ui.lbl_fashionStone.text = Globalization.getString("split.27");
               this.ui.txt_fashionStone.text = (Template_Mounts(data.template).split_getDecorationCrystal[2] * MountsItem(data).item_num).toString();
               this.changeVisible(true);
            }
            else if(data is DirectUse)
            {
               if(Template_DirectUse(data.template).use_getMountsDecoration)
               {
                  this.ui.txt_yueli.text = (Template_DirectUse(data.template).split_CostexpGetbellyGetcrystal[0] * DirectUse(data).item_num).toString();
                  this.ui.txt_belly.text = (Template_DirectUse(data.template).split_CostexpGetbellyGetcrystal[1] * DirectUse(data).item_num).toString();
                  this.ui.lbl_fashionStone.text = Globalization.getString("split.27");
                  this.ui.txt_fashionStone.text = (Template_DirectUse(data.template).split_CostexpGetbellyGetcrystal[2] * DirectUse(data).item_num).toString();
                  this.changeVisible(true);
               }
            }
            else if(data is DevilFruit)
            {
               this.changeVisible(true);
               this.ui.txt_yueli.text = Template_DevilFruit(data.template).decompose_need_prestige[1].toString();
               this.ui.lbl_belly.text = Globalization.getString("split.30");
               this.ui.txt_belly.text = (DevilFruit(data).exp + DevilFruit(data).mergeAddExp()).toString();
               this.ui.lbl_fashionStone.text = Globalization.getString("finestrength.7");
               num = 0;
               costArr = Template_DevilFruit(data.template).fine_cost_materal;
               i = 0;
               while(i < DevilFruit(data).evo_level)
               {
                  if(costArr.hasOwnProperty(i))
                  {
                     num += int(costArr[i]);
                  }
                  else
                  {
                     num += int(costArr[costArr.length - 1]);
                  }
                  i++;
               }
               this.ui.txt_fashionStone.text = String(num);
            }
            else
            {
               this.ui.txt_yueli.text = String(data.item_num * int(XmlManager.duihuan.children().(@id == data.template.splitID).@yueli));
               this.changeVisible(false);
            }
            this.ui.txt_name.text = data.name;
            isTreasure = data is TreasureItem;
            if(isTreasure)
            {
               this.ui.txt_element.text = "" + TreasureItem(data).elementNum;
               this.ui.txt_enegry.text = "" + TreasureItem(data).enegryNum;
               this.changeVisible(false);
            }
            else
            {
               this.ui.txt_element.text = "";
               this.ui.txt_enegry.text = "";
            }
         }
         else
         {
            tips = "";
            if(data is TreasureItem)
            {
               tips = Globalization.getString("split.23");
            }
            else
            {
               tips = Globalization.getString("split.3");
            }
            p = new Point(this.x + this.width / 5,this.y + this.height / 3);
            AppFacade.instance.sendNotification(NoticeConst.POP_TEXT_TIPS,{
               "text":tips,
               "textFormat":TextFormatLib.format_0xFF0000_14px,
               "point":p
            });
         }
      }
      
      private function changeVisible(param1:Boolean) : void
      {
         this.ui.bg_fashionStone.visible = param1;
         this.ui.lbl_fashionStone.visible = param1;
         this.ui.txt_fashionStone.visible = param1;
         this.ui.lbl_element.visible = !param1;
         this.ui.lbl_enery.visible = !param1;
         this.ui.txt_element.visible = !param1;
         this.ui.txt_enegry.visible = !param1;
         this.ui.bg_element.visible = !param1;
         this.ui.bg_enegry.visible = !param1;
      }
      
      override public function show(param1:Object) : void
      {
         super.show(param1);
         this.ui.btn_change.enabled = false;
         this.ui.btn_receive.enabled = false;
         this.ui.bgMC.play();
         this.ui.resetMainSlot();
      }
      
      override public function close() : void
      {
         super.close();
         this.ui.bgMC.stop();
         if(PopUpCenter.containsWin(ModuleName.module_backPack))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.module_backPack,ModuleParams.act_Close));
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(SplitEquipMediator.NAME);
      }
      
      public function get canExchange() : Boolean
      {
         return this._canExchange;
      }
      
      public function set canExchange(param1:Boolean) : void
      {
         this._canExchange = param1;
         if(this._canExchange)
         {
            this.ui.btn_change.visible = true;
            this.ui.btn_change.enabled = false;
            this.ui.btn_receive.visible = false;
         }
         else
         {
            this.ui.btn_receive.visible = true;
            this.ui.btn_receive.enabled = true;
            this.ui.btn_change.visible = false;
         }
      }
      
      override public function get width() : Number
      {
         return this.curW;
      }
   }
}

