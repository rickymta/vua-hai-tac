package game.modules.seaSoul.view
{
   import flash.display.Sprite;
   import flash.events.MouseEvent;
   import flash.text.TextFormat;
   import game.behavior.BehaviorManager;
   import game.behavior.ForbidenSomeMouseEventAtInteractiveObject;
   import game.manager.UIManager;
   import game.modules.seaSoul.manager.SeaSoulManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.Button;
   import mmo.ui.control.button.ButtonModel;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class RefineSelectWin extends PopUpWindow
   {
      
      public static const NAME:String = "game.modules.seaSoul.view.RefineSelectWin";
      
      private var _numBtn10:ImgButton;
      
      private var _numBtn20:ImgButton;
      
      private var _numBtn50:ImgButton;
      
      private var _numBtn100:ImgButton;
      
      private var _refineNumLabel:Label;
      
      private var _costLabel:Label;
      
      private var _okBtn:Button;
      
      private var _cancelBtn:Button;
      
      private var _selBtn:ImgButton;
      
      public var confirmHandler:Function;
      
      private var _refineNum:int;
      
      public function RefineSelectWin()
      {
         super(350,274);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("refineTitle").bitmapData);
         this.addUI();
      }
      
      private function addUI() : void
      {
         var _loc1_:UISkin = UIManager.getUISkin("pane_bg_light");
         _loc1_.x = 8;
         _loc1_.setSize(324,226);
         pane.addChild(_loc1_);
         var _loc2_:UISkin = UIManager.getUISkin("train_bg");
         _loc2_.x = 21;
         _loc2_.y = 8;
         _loc2_.setSize(296,178);
         pane.addChild(_loc2_);
         var _loc3_:Sprite = new Sprite();
         _loc3_.x = 25;
         _loc3_.y = 11;
         pane.addChild(_loc3_);
         this._numBtn10 = new ImgButton(UIManager.getMultiUISkin("seaSoulNumBg1"));
         this._numBtn10.textLabel.defaultTextFormat = TextFormatLib.format_Verdana_0xFFFFFF_12px;
         this._numBtn10.text = "10";
         _loc3_.addChild(this._numBtn10);
         this._numBtn20 = new ImgButton(UIManager.getMultiUISkin("seaSoulNumBg2"));
         this._numBtn20.x = 70;
         this._numBtn20.textLabel.defaultTextFormat = TextFormatLib.format_Verdana_0xFFFFFF_12px;
         this._numBtn20.text = "20";
         _loc3_.addChild(this._numBtn20);
         this._numBtn50 = new ImgButton(UIManager.getMultiUISkin("seaSoulNumBg3"));
         this._numBtn50.x = 144;
         this._numBtn50.textLabel.defaultTextFormat = TextFormatLib.format_Verdana_0xFFFFFF_12px;
         this._numBtn50.text = "50";
         _loc3_.addChild(this._numBtn50);
         this._numBtn100 = new ImgButton(UIManager.getMultiUISkin("seaSoulNumBg4"));
         this._numBtn100.x = 218;
         this._numBtn100.textLabel.defaultTextFormat = TextFormatLib.format_Verdana_0xFFFFFF_12px;
         this._numBtn100.text = "100";
         _loc3_.addChild(this._numBtn100);
         var _loc4_:Label = new Label(Globalization.getString("seaSoul.10"),TextFormatLib.format_0xFFB932_14px_center);
         _loc4_.x = 84;
         _loc4_.y = 80;
         pane.addChild(_loc4_);
         var _loc5_:UISkin = UIManager.getUISkin("pane_normal");
         _loc5_.setSize(120,24);
         _loc5_.x = 156;
         _loc5_.y = 76;
         pane.addChild(_loc5_);
         this._refineNumLabel = new Label("0",TextFormatLib.format_0xFFFFFF_12px_center);
         this._refineNumLabel.x = _loc5_.x + 3;
         this._refineNumLabel.y = _loc5_.y + 2;
         pane.addChild(this._refineNumLabel);
         var _loc6_:UISkin = UIManager.getUISkin("text_bg_2");
         _loc6_.x = 30;
         _loc6_.y = 110;
         _loc6_.setSize(276,46);
         pane.addChild(_loc6_);
         var _loc7_:TextFormat = new TextFormat("Verdana",12,16772489);
         _loc7_.leading = 4;
         this._costLabel = new Label("",_loc7_);
         this._costLabel.width = 276;
         this._costLabel.wordWrap = true;
         this._costLabel.y = 114;
         this._costLabel.x = 40;
         pane.addChild(this._costLabel);
         var _loc8_:Label = new Label(Globalization.getString("seaSoul.37"),TextFormatLib.format_verdana_0xff0000_12px);
         _loc8_.x = 66;
         _loc8_.y = 160;
         pane.addChild(_loc8_);
         this._okBtn = new Button(Globalization.queding,null,78);
         this._okBtn.x = 86;
         this._okBtn.y = 186;
         pane.addChild(this._okBtn);
         this._cancelBtn = new Button(Globalization.quxiao,null,78);
         this._cancelBtn.x = 186;
         this._cancelBtn.y = 186;
         pane.addChild(this._cancelBtn);
         pane.addEventListener(MouseEvent.CLICK,this.onClickPanelHandler);
         this.showHander = this.showHandler;
      }
      
      private function showHandler(param1:Object) : void
      {
         this._refineNum = 10;
         this.setSelBtn(this._numBtn10);
         this._costLabel.htmlText = SeaSoulManager.getRefineTips(this._refineNum);
         this._refineNumLabel.text = String(this._refineNum);
      }
      
      private function setBtn(param1:ImgButton) : void
      {
         param1.goState(2);
         BehaviorManager.getInstance().addBehaviorAt(ForbidenSomeMouseEventAtInteractiveObject,param1,MouseEvent.MOUSE_UP,MouseEvent.MOUSE_OVER,MouseEvent.MOUSE_DOWN,MouseEvent.MOUSE_OUT,MouseEvent.CLICK);
      }
      
      private function resetBtn(param1:ImgButton) : void
      {
         param1.goState(0);
         BehaviorManager.getInstance().removeBehavior(ForbidenSomeMouseEventAtInteractiveObject,param1);
      }
      
      private function setSelBtn(param1:ImgButton) : void
      {
         if(this._selBtn)
         {
            this.resetBtn(this._selBtn);
         }
         this.setBtn(param1);
         this._selBtn = param1;
      }
      
      private function onClickPanelHandler(param1:MouseEvent) : void
      {
         var _loc2_:ButtonModel = param1.target as ButtonModel;
         if(_loc2_ == null)
         {
            return;
         }
         switch(_loc2_)
         {
            case this._numBtn10:
               this._refineNum = 10;
               this._costLabel.htmlText = SeaSoulManager.getRefineTips(this._refineNum);
               this.setSelBtn(this._numBtn10);
               break;
            case this._numBtn20:
               this._refineNum = 20;
               this._costLabel.htmlText = SeaSoulManager.getRefineTips(this._refineNum);
               this.setSelBtn(this._numBtn20);
               break;
            case this._numBtn50:
               this._refineNum = 50;
               this._costLabel.htmlText = SeaSoulManager.getRefineTips(this._refineNum);
               this.setSelBtn(this._numBtn50);
               break;
            case this._numBtn100:
               this._refineNum = 100;
               this._costLabel.htmlText = SeaSoulManager.getRefineTips(this._refineNum);
               this.setSelBtn(this._numBtn100);
               break;
            case this._okBtn:
               this.confirmHandler && this.confirmHandler(this._refineNum);
               this.close();
               break;
            case this._cancelBtn:
               this.close();
         }
         this._refineNumLabel.text = String(this._refineNum);
      }
      
      private function setCostData(param1:String) : void
      {
      }
   }
}

