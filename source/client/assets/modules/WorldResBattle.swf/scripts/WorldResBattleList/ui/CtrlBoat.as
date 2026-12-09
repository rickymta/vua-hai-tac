package WorldResBattleList.ui
{
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   
   public class CtrlBoat extends Sprite
   {
      
      protected var boatTypes:Array = [1];
      
      public var lblA:Label;
      
      public var lblD:Label;
      
      public var lblName:Label;
      
      protected var boatTypesContaier:Sprite;
      
      public function CtrlBoat()
      {
         super();
         this.boatTypesContaier = new Sprite();
         addChild(this.boatTypesContaier);
         var _loc1_:UISkin = UIManager.getUISkin("arrowboss");
         _loc1_.x = 2;
         _loc1_.y = 42;
         addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("battleFieldShield");
         _loc2_.x = 30;
         _loc2_.y = 42;
         addChild(_loc2_);
         this.lblA = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.lblA.x = _loc1_.x + _loc1_.width + 1;
         this.lblA.y = 42;
         addChild(this.lblA);
         this.lblD = new Label("",TextFormatLib.format_0xffb932_12px_verdana);
         this.lblD.x = _loc2_.x + _loc2_.width + 1;
         this.lblD.y = 42;
         addChild(this.lblD);
         this.lblName = new Label("",TextFormatLib.format_0xffb932_12px);
         addChild(this.lblName);
      }
      
      protected function removeAllBoatTypes() : void
      {
         while(this.boatTypesContaier.numChildren > 0)
         {
            this.boatTypesContaier.removeChildAt(this.boatTypesContaier.numChildren - 1);
         }
      }
   }
}

