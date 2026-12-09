package pet.mvc.view.deputyCompound
{
   import flash.events.MouseEvent;
   import game.data.pet.PetData;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.window.PopUpWindow;
   import pet.mvc.mc.DeputPetSlot;
   import util.Globalization;
   
   public class PetGroupPane extends PopUpWindow
   {
      
      public static const NAME:String = "PetGroupPane";
      
      public var box:UIBox;
      
      public var btn_colse:Button;
      
      public function PetGroupPane()
      {
         super(356,248);
         title = Globalization.getString("deputyPet.45");
         var _loc1_:UISkin = UIManager.getUISkin("text_bg_19");
         _loc1_.x = 5;
         _loc1_.y = 32;
         _loc1_.setSize(342,180);
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc2_.setSize(313,73);
         _loc2_.x = 19;
         _loc2_.y = 46;
         addChild(_loc2_);
         var _loc3_:UISkin = UIManager.getUISkin("bg_hero_normal");
         _loc3_.setSize(313,73);
         _loc3_.x = 19;
         _loc3_.y = 126;
         addChild(_loc3_);
         this.box = new UIBox();
         this.box.x = 30;
         this.box.y = 50;
         this.box.rowMaxChildrenNumber = 2;
         this.box.lineMaxChildrenNumber = 5;
         this.box.lineSpace = 35;
         this.box.rowSpace = 10;
         addChild(this.box);
         this.btn_colse = new Button(Globalization.getString("answerAct.4"),TextFormatLib.format_0xFFB932_12px,70,UIManager.getMultiUISkin("button_big"));
         this.btn_colse.x = 130;
         this.btn_colse.y = 211;
         addChild(this.btn_colse);
         this.btn_colse.addEventListener(MouseEvent.CLICK,this.closeHandler);
      }
      
      private function closeHandler(param1:MouseEvent) : void
      {
         this.close();
      }
      
      override public function show(param1:Object) : void
      {
         var _loc4_:DeputPetSlot = null;
         var _loc2_:Array = param1 as Array;
         clearAllChild(this.box);
         var _loc3_:int = 0;
         while(_loc3_ < _loc2_.length)
         {
            _loc4_ = new DeputPetSlot();
            _loc4_.setData(PetData(_loc2_[_loc3_]),false);
            this.box.addChild(_loc4_);
            _loc3_++;
         }
      }
   }
}

