package strengthen.mvc.view.mc
{
   import flash.events.MouseEvent;
   import game.drag.DragSourceTypeLib;
   import game.items.ItemManager;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.Item;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotItem;
   import mmo.ui.control.slot.SlotTemplete;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class FruitCompsitionWindow extends PopUpWindow
   {
      
      public static const NAME:String = "FruitCompsitionWindow";
      
      public var slot:Slot;
      
      public var slot1:Slot;
      
      public function FruitCompsitionWindow()
      {
         super(302,168);
         setTitleImageData(UIManager.getUISkin("titleTip").bitmapData);
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_19");
         _loc1_.x = 10;
         _loc1_.y = 30;
         _loc1_.setSize(284,98);
         addChild(_loc1_);
         var _loc2_:Label = new Label(Globalization.getString("HappyBigWheelModule.2"),TextFormatLib.format_0xFFB932_12px_songti,[FilterLib.glow_0x272727]);
         _loc2_.x = 100;
         _loc2_.y = 40;
         addChild(_loc2_);
         this.slot = new Slot();
         this.slot.x = 85;
         this.slot.y = 60;
         addChild(this.slot);
         this.slot1 = new Slot();
         this.slot1.x = 145;
         this.slot1.y = 60;
         addChild(this.slot1);
         var _loc3_:Button = new Button(Globalization.getString("answerAct.4"),TextFormatLib.format_0xFFB932_12px_songti,80,UIManager.getMultiUISkin("btn_normal"));
         _loc3_.x = 110;
         _loc3_.y = 130;
         addChild(_loc3_);
         _loc3_.addEventListener(MouseEvent.CLICK,this.btnHandler);
      }
      
      private function getSlotItem(param1:Item, param2:*) : SlotItem
      {
         var _loc3_:SlotItem = new SlotItem();
         _loc3_.dragSourceType = DragSourceTypeLib.FUSION_DEVILFRUIT;
         if(param1 == null)
         {
            return _loc3_;
         }
         _loc3_.num = param1.item_num;
         _loc3_.item = param1;
         return _loc3_;
      }
      
      override public function show(param1:Object) : void
      {
         var _loc3_:Item = null;
         var _loc4_:IBasicInterface = null;
         var _loc5_:SlotTemplete = null;
         this.slot.clearInfo();
         this.slot1.clearInfo();
         var _loc2_:Array = param1 as Array;
         if(_loc2_.length == 1)
         {
            this.slot.x = 125;
            this.slot.y = 60;
            _loc3_ = ItemManager.getInstance().getItemInstanceByID(_loc2_[0]);
            this.slot.setItem(this.getSlotItem(_loc3_,_loc3_.template),false,false,false,true);
            this.slot1.visible = false;
         }
         else
         {
            this.slot1.visible = true;
            this.slot.x = 85;
            this.slot.y = 60;
            _loc4_ = ItemManager.getInstance().getItemTemplate(_loc2_[0]);
            _loc5_ = new SlotTemplete();
            _loc5_.tempID = _loc4_.id;
            _loc5_.num = 1;
            this.slot.setItem(_loc5_,false,false,false,true);
            _loc4_ = ItemManager.getInstance().getItemTemplate(_loc2_[1]);
            _loc5_ = new SlotTemplete();
            _loc5_.tempID = _loc4_.id;
            _loc5_.num = 1;
            this.slot1.setItem(_loc5_,false,false,false,true);
         }
      }
      
      private function btnHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
   }
}

