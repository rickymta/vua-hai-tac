package bloodwar.view
{
   import bloodwar.compent.BloodWarAllocaItem;
   import bloodwar.mediator.BloodWarAllocaMediator;
   import bloodwar.proxy.BloodWarProxy;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class BloodWarAllocaWindow extends PopUpWindow
   {
      
      public var item1:BloodWarAllocaItem;
      
      public var item2:BloodWarAllocaItem;
      
      public var item3:BloodWarAllocaItem;
      
      public var items:Array;
      
      private var txt1Bg:UISkin;
      
      private var txt1:Label;
      
      public var allocaAllBtn:Button;
      
      public var tipLab:Label;
      
      public var skipFight:CheckBox;
      
      public function BloodWarAllocaWindow(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = false)
      {
         super(600,250,UIManager.getUISkin("BloodWarIcon6"),false);
         this.isLive = false;
         this.setTitleImageData(AssetManager.getImgData("BloodWarIcon12"));
         addChild(this.txt1Bg = UIManager.getUISkin("text_bg_2"));
         this.txt1Bg.setSize(280,30);
         this.txt1Bg.x = 160;
         this.txt1Bg.y = 30;
         addChild(this.txt1 = new Label(Globalization.getString("bloodwar.50"),TextFormatLib.format_0xFFB932_12px));
         this.txt1.x = this.txt1Bg.x + 20;
         this.txt1.y = this.txt1Bg.y + 5;
         addChild(this.item1 = new BloodWarAllocaItem());
         this.item1.x = 110;
         addChild(this.item2 = new BloodWarAllocaItem());
         this.item2.x = this.item1.x + 130;
         addChild(this.item3 = new BloodWarAllocaItem());
         this.item3.x = this.item2.x + 130;
         this.item1.y = this.item2.y = this.item3.y = 70;
         this.items = [this.item1,this.item2,this.item3];
         addChild(this.skipFight = new CheckBox(Globalization.getString("bloodwar.83"),TextFormatLib.format_0xFFB932_12px));
         this.skipFight.x = this.item3.x + 80 + 40;
         this.skipFight.y = 60;
         this.skipFight.isCheck = false;
         addChild(this.allocaAllBtn = new Button(Globalization.getString("bloodwar.65"),null,80));
         this.allocaAllBtn.x = 252;
         this.allocaAllBtn.y = 210;
         this.allocaAllBtn.visible = false;
         addChild(this.tipLab = new Label(Globalization.getString("bloodwar.50"),TextFormatLib.format_0xFFB932_12px));
         this.tipLab.x = 200;
         this.tipLab.y = 210;
         this.tipLab.mouseEnabled = false;
         AppFacade.instance.registerMediator(new BloodWarAllocaMediator(BloodWarAllocaMediator.NAME,this));
      }
      
      override public function close() : void
      {
         var _loc1_:BloodWarProxy = AppFacade.instance.retrieveProxy(BloodWarProxy.NAME) as BloodWarProxy;
         if(_loc1_.windowMustOpen)
         {
            return;
         }
         super.close();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(BloodWarAllocaMediator.NAME);
         super.dispose();
      }
   }
}

