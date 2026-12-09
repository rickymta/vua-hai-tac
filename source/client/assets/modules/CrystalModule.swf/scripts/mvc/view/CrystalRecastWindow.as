package mvc.view
{
   import flash.display.MovieClip;
   import flash.events.MouseEvent;
   import game.drag.DragManager;
   import game.drag.DragSprite;
   import game.drag.IDropable;
   import game.items.framework.items.Equipment;
   import game.items.framework.items.Item;
   import game.items.framework.templates.*;
   import game.manager.AssetManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import game.mvc.NoticeConst;
   import game.mvc.module.ModuleName;
   import game.mvc.module.ModuleParams;
   import mmo.ui.control.PopUpCenter;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import mvc.mediators.CrystalRecastMediator;
   
   public class CrystalRecastWindow extends PopUpWindow implements IDropable
   {
      
      public var ui:CrastalEquipUI;
      
      public var itemId:int;
      
      public var costGold:int;
      
      public var itemCrtstal:Item;
      
      public function CrystalRecastWindow()
      {
         super(384,428);
         this.isLive = false;
         setTitleImageData(AssetManager.getImgData("crtstal_recastTitle"));
         this.ui = new CrastalEquipUI();
         pane.addChild(this.ui);
         this.ui.btn_desc.addEventListener(MouseEvent.CLICK,this.btn_descHandler);
         AppFacade.instance.registerMediator(new CrystalRecastMediator(this));
      }
      
      private function btn_descHandler(param1:MouseEvent) : void
      {
         if(PopUpCenter.containsWin(CrystalEquipDesc.NAME))
         {
            return;
         }
         var _loc2_:CrystalEquipDesc = new CrystalEquipDesc();
         PopUpCenter.addPopUp(CrystalEquipDesc.NAME,_loc2_,true,true);
      }
      
      public function setMianSlotData(param1:Item, param2:int = 1) : void
      {
         var st:SlotItem = null;
         var xml:XML = null;
         var costCrystal:int = 0;
         var targItem:SlotItem = null;
         var st2:SlotTemplete = null;
         var data:Item = param1;
         var num:int = param2;
         this.ui.clearInfo();
         st = new SlotItem();
         st.item = data;
         st.num = num;
         this.itemId = data.item_id;
         this.itemCrtstal = data;
         this.ui.mainslot.setItem(st,false,true,true,false);
         xml = XmlManager.getXml("equipGildCost").elements().(@id == Template_Equipment(data.template).gildingId)[0];
         costCrystal = this.costStone(xml,data);
         this.costGold = int(xml.@regild_goldcost);
         this.ui.txt_name.htmlText = data.name.toString();
         this.ui.txt_belly.htmlText = costCrystal.toString();
         this.ui.txt_yueli.htmlText = xml.@regild_goldcost;
         this.ui.txt_Lv.visible = true;
         this.ui.txt_lvStar.visible = true;
         this.ui.slot1.visible = true;
         targItem = new SlotItem();
         targItem.item = data.clone();
         Equipment(targItem.item).gildlevel = 0;
         this.ui.slot1.setItem(targItem,false,false,false,false);
         this.ui.slot2.visible = true;
         st2 = new SlotTemplete();
         st2.tempID = 120015;
         st2.num = int(costCrystal);
         this.ui.slot2.setItem(st2,false,false,false,false);
         this.ui.setStar(Equipment(data).gildlevel);
         this.ui.btn_change.enabled = true;
      }
      
      public function costStone(param1:XML, param2:Item) : int
      {
         var _loc5_:String = null;
         var _loc3_:int = 0;
         var _loc4_:int = 1;
         while(_loc4_ <= Equipment(param2).gildlevel)
         {
            _loc5_ = "lv_num_" + _loc4_;
            _loc3_ += int(param1.attribute(_loc5_));
            _loc4_++;
         }
         return _loc3_;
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
      
      override public function close() : void
      {
         super.close();
         if(PopUpCenter.containsWin(ModuleName.CRYSTALDONATEBAG))
         {
            AppFacade.instance.sendNotification(NoticeConst.HANDLE_MODULE,new ModuleParams(ModuleName.CRYSTALDONATEBAG,ModuleParams.act_Close));
         }
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(CrystalRecastMediator.NAME);
      }
      
      public function dragHandler(param1:String, param2:DragSprite, param3:IDropable) : void
      {
         switch(param1)
         {
            case DragManager.OVER:
            case DragManager.OUT:
               break;
            case DragManager.DROP:
               this.setMianSlotData((param2.data as SlotItem).item,(param2.data as SlotItem).item.item_num);
               param2.sourceSp.dragOver();
               param2.dragOver();
         }
      }
   }
}

