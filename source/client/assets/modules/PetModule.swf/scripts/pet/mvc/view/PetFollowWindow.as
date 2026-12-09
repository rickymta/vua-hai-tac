package pet.mvc.view
{
   import flash.events.MouseEvent;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.RadioButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import pet.mvc.mediator.PetFollowMediator;
   import util.Globalization;
   
   public class PetFollowWindow extends PopUpWindow
   {
      
      public static const NAME:String = "PetFollowWindow";
      
      public var petLable:Label;
      
      public var copetLabel:Label;
      
      public var petfolBtn:RadioButton;
      
      public var petNotFolBtn:RadioButton;
      
      public var copetfolBtn:RadioButton;
      
      public var copetNotFolBtn:RadioButton;
      
      public var sureBtn:Button;
      
      public var cancelBtn:Button;
      
      public function PetFollowWindow(param1:int = 100, param2:int = 100)
      {
         super(320,180);
         this.title = Globalization.getString("copetRoom.14");
         var _loc3_:UISkin = UIManager.getUISkin("text_bg_11");
         _loc3_.x = 10;
         _loc3_.y = 35;
         _loc3_.setSize(300,130);
         addChild(_loc3_);
         this.petLable = new Label(Globalization.getString("copetRoom.15"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.petLable.x = 40;
         this.petLable.y = 45;
         addChild(this.petLable);
         this.copetLabel = new Label(Globalization.getString("copetRoom.16"),TextFormatLib.format_0xffb932_12px,[FilterLib.glow_0x272727]);
         this.copetLabel.x = 40;
         this.copetLabel.y = 75;
         addChild(this.copetLabel);
         this.petfolBtn = new RadioButton(Globalization.getString("copetRoom.17"),TextFormatLib.format_0xffb932_12px);
         this.petfolBtn.x = 155;
         this.petfolBtn.y = 48;
         addChild(this.petfolBtn);
         this.petNotFolBtn = new RadioButton(Globalization.getString("copetRoom.18"),TextFormatLib.format_0xffb932_12px);
         this.petNotFolBtn.x = 215;
         this.petNotFolBtn.y = 48;
         addChild(this.petNotFolBtn);
         this.petfolBtn.gpName = this.petNotFolBtn.gpName = "petfolBtn";
         this.copetfolBtn = new RadioButton(Globalization.getString("copetRoom.17"),TextFormatLib.format_0xffb932_12px);
         this.copetfolBtn.x = 155;
         this.copetfolBtn.y = 78;
         addChild(this.copetfolBtn);
         this.copetNotFolBtn = new RadioButton(Globalization.getString("copetRoom.18"),TextFormatLib.format_0xffb932_12px);
         this.copetNotFolBtn.x = 215;
         this.copetNotFolBtn.y = 78;
         addChild(this.copetNotFolBtn);
         this.copetfolBtn.gpName = this.copetNotFolBtn.gpName = "copetNotFolBtn";
         var _loc4_:Label = new Label(Globalization.getString("copetRoom.22"),TextFormatLib.orange_12px,[FilterLib.glow_0x272727]);
         _loc4_.x = 70;
         _loc4_.y = 100;
         addChild(_loc4_);
         this.sureBtn = new Button(Globalization.getString("copetRoom.19"),TextFormatLib.format_0xFFB932_12px_center,80,UIManager.getMultiUISkin("button_big"));
         this.sureBtn.x = 55;
         this.sureBtn.y = 125;
         addChild(this.sureBtn);
         this.cancelBtn = new Button(Globalization.getString("copetRoom.20"),TextFormatLib.format_0xFFB932_12px_center,80,UIManager.getMultiUISkin("button_big"));
         this.cancelBtn.x = 195;
         this.cancelBtn.y = 125;
         addChild(this.cancelBtn);
         this.cancelBtn.addEventListener(MouseEvent.CLICK,this.cancelHandler);
         AppFacade.instance.registerMediator(new PetFollowMediator(this));
      }
      
      private function cancelHandler(param1:MouseEvent) : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         super.dispose();
         AppFacade.instance.removeMediator(PetFollowMediator.NAME);
      }
   }
}

