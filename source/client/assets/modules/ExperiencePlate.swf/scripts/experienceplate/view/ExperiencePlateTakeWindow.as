package experienceplate.view
{
   import experienceplate.mediator.ExperiencePlateTakeMediator;
   import flash.display.DisplayObject;
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import flash.text.TextFormat;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ui.control.ClassFactory;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.list.TileList;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ExperiencePlateTakeWindow extends PopUpWindow
   {
      
      public var list:TileList;
      
      public var exp:Label;
      
      public var onClose:Function;
      
      public function ExperiencePlateTakeWindow()
      {
         var _loc1_:Sprite = null;
         var _loc2_:DisplayObject = null;
         super(493,280);
         this.isLive = false;
         this.setTitleImageData(AssetManager.getImgData("ExperiencePlateTakeTitle"));
         addChild(_loc2_ = UIManager.getUISkin("pane_bg_black"));
         _loc2_.x = 10;
         _loc2_.y = 40;
         (_loc2_ as UISkin).setSize(473,220);
         addChild(_loc2_ = UIManager.getUISkin("ExperiencePlateTakeExpLabelBg"));
         _loc2_.x = 91;
         _loc2_.y = 50;
         addChild(this.exp = new Label("",new TextFormat("Verdana",18,16773120)));
         this.exp.x = 250;
         this.exp.y = 56;
         this.exp.autoSize = TextFieldAutoSize.CENTER;
         addChild(this.list = new TileList(108,128,new ClassFactory(ExperiencePlateTakeRender),4));
         this.list.x = 20;
         this.list.y = 95;
         this.list.canFouces = this.list.canSelected = false;
         addChild(_loc2_ = new Label("",new TextFormat("Verdana",12,16772489)));
         _loc2_.x = this.width >> 1;
         _loc2_.y = 220;
         (_loc2_ as Label).autoSize = TextFieldAutoSize.CENTER;
         (_loc2_ as Label).text = Globalization.getString("experienceplate.29");
         AppFacade.instance.registerMediator(new ExperiencePlateTakeMediator(ExperiencePlateTakeMediator.NAME,this));
      }
      
      override public function close() : void
      {
         this.onClose && this.onClose();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(ExperiencePlateTakeMediator.NAME);
         super.dispose();
      }
   }
}

