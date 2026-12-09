package integralback.view
{
   import flash.display.Sprite;
   import flash.text.TextFormat;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.mvc.AppFacade;
   import integralback.mediator.IntegralBackMediator;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   
   public class IntegralBackWin extends PopUpWindow
   {
      
      private var roleLb:Label;
      
      public function IntegralBackWin()
      {
         super(578,305);
         setTitleImageData(AssetManager.getImgData("intergralBackModuleTitle"),-10);
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.x = 8;
         _loc1_.y = 30;
         _loc1_.width = 563;
         _loc1_.height = 265;
         addChild(_loc1_);
         _loc1_ = UIManager.getUISkin("integralBackCompBg");
         _loc1_.x = 15 + 20 + 2 - 7;
         _loc1_.y = 30 + 115 + 40;
         _loc1_.width = 520;
         _loc1_.height = 95;
         addChild(_loc1_);
         var _loc2_:ScrollPane = new ScrollPane(525,90);
         _loc2_.x = 20 - 7;
         _loc2_.y = 187;
         this.addChild(_loc2_);
         var _loc3_:Sprite = new Sprite();
         _loc3_.x = 5 + 20;
         _loc3_.y = 5;
         _loc2_.addToPane(_loc3_);
         var _loc4_:String = XmlManager.integralBackXml.children()[0].attribute("help");
         var _loc5_:TextFormat = new TextFormat("Verdana",12,16772489);
         _loc5_.leading = 5;
         this.roleLb = new Label("",_loc5_);
         this.roleLb.htmlText = decodeURIComponent(_loc4_.replace(/\\n/g,"\n"));
         this.roleLb.width = 515;
         this.roleLb.multiline = true;
         this.roleLb.wordWrap = true;
         _loc3_.addChild(this.roleLb);
         AppFacade.instance.registerMediator(new IntegralBackMediator(this));
      }
      
      public function initData(param1:Object) : void
      {
         var _loc2_:Object = null;
         var _loc3_:IntegralLittleGroup = null;
         for(_loc2_ in param1)
         {
            _loc3_ = new IntegralLittleGroup(int(_loc2_));
            _loc3_.groupId = int(_loc2_);
            _loc3_.y = int(int(_loc2_) - 1) * 45 + 45;
            _loc3_.name = "comp" + int(_loc2_);
            _loc3_.refreshUI(int(_loc2_),param1[_loc2_]);
            _loc3_.x = 20;
            addChild(_loc3_);
         }
      }
      
      override public function close() : void
      {
         super.close();
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(IntegralBackMediator.NAME);
         super.dispose();
      }
   }
}

