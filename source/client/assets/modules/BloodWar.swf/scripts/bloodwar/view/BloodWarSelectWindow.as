package bloodwar.view
{
   import bloodwar.compent.BloodWarSelectItem;
   import bloodwar.mediator.BloodWarSelectMediator;
   import bloodwar.proxy.BloodWarProxy;
   import flash.display.BitmapData;
   import flash.display.MovieClip;
   import flash.display.Sprite;
   import flash.events.Event;
   import flash.geom.Matrix;
   import game.manager.AssetManager;
   import game.manager.UIManager;
   import game.mvc.AppFacade;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.CheckBox;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.movieclip.LoopTimeMovieClip;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class BloodWarSelectWindow extends PopUpWindow
   {
      
      public var item1:BloodWarSelectItem;
      
      public var item2:BloodWarSelectItem;
      
      public var item3:BloodWarSelectItem;
      
      public var items:Array;
      
      public var levelImageParent:Sprite;
      
      public var txt1Bg:UISkin;
      
      public var txt1:Label;
      
      public var txt2:Label;
      
      public var effect:LoopTimeMovieClip;
      
      public var doEffectdEnd:Function;
      
      public var skipFight:CheckBox;
      
      public function BloodWarSelectWindow(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         super(600,250,UIManager.getUISkin("BloodWarIcon6"),false);
         this.isLive = false;
         addChild(this.levelImageParent = new Sprite());
         this.levelImageParent.y = -10;
         this.levelImageParent.x = 80;
         addChild(this.txt1Bg = UIManager.getUISkin("text_bg_2"));
         this.txt1Bg.setSize(280,30);
         this.txt1Bg.x = 160;
         this.txt1Bg.y = 30;
         addChild(this.txt1 = new Label("",TextFormatLib.format_0xFFB932_12px));
         this.txt1.x = this.txt1Bg.x + 10;
         this.txt1.y = this.txt1Bg.y + 5;
         addChild(this.item1 = new BloodWarSelectItem());
         this.item1.x = 170;
         addChild(this.item2 = new BloodWarSelectItem());
         this.item2.x = this.item1.x + 80;
         addChild(this.item3 = new BloodWarSelectItem());
         this.item3.x = this.item2.x + 80;
         this.item1.y = this.item2.y = this.item3.y = 70;
         this.items = [this.item1,this.item2,this.item3];
         addChild(this.skipFight = new CheckBox(Globalization.getString("bloodwar.83"),TextFormatLib.format_0xFFB932_12px));
         this.skipFight.x = this.item3.x + 80 + 10;
         this.skipFight.y = 60;
         this.skipFight.isCheck = false;
         addChild(this.txt2 = new Label(Globalization.getString("bloodwar.49"),TextFormatLib.format_0xFFB932_12px));
         this.txt2.x = 230;
         this.txt2.y = 220;
         AppFacade.instance.registerMediator(new BloodWarSelectMediator(BloodWarSelectMediator.NAME,this));
      }
      
      override public function dispose() : void
      {
         AppFacade.instance.removeMediator(BloodWarSelectMediator.NAME);
         super.dispose();
      }
      
      public function showLevel(param1:int) : void
      {
         var _loc7_:BitmapData = null;
         var _loc10_:int = 0;
         var _loc11_:Matrix = null;
         var _loc2_:BitmapData = AssetManager.getImgData("BloodWarIcon13");
         var _loc3_:BitmapData = AssetManager.getImgData("BloodWarIcon14");
         var _loc4_:int = Math.max(_loc2_.height,_loc3_.height);
         var _loc5_:Array = [];
         var _loc6_:int = 0;
         while(param1 != 0)
         {
            _loc10_ = param1 % 10;
            param1 = int(param1 / 10);
            _loc7_ = AssetManager.getImgData("BloodWarNum" + _loc10_);
            _loc5_.unshift(_loc7_);
            _loc6_ += _loc7_.width;
            _loc4_ = Math.max(_loc4_,_loc7_.height);
         }
         var _loc8_:BitmapData = new BitmapData(_loc2_.height + _loc3_.height + _loc6_,_loc4_,true,16777215);
         var _loc9_:int = 0;
         _loc5_.unshift(_loc2_);
         _loc5_.push(_loc3_);
         for each(_loc7_ in _loc5_)
         {
            _loc11_ = new Matrix();
            _loc11_.translate(_loc9_,0);
            _loc8_.draw(_loc7_,_loc11_);
            _loc9_ += _loc7_.width;
            _loc7_.dispose();
         }
         this.setTitleImageData(_loc8_);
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
      
      public function showEffect(param1:Object) : void
      {
         var _loc2_:MovieClip = AssetManager.getMc("heffect_4");
         addChild(this.effect = new LoopTimeMovieClip(_loc2_,"BLOODWAR_SELECT_EFFECT1_OVER",1,true,param1,true));
         var _loc3_:BloodWarSelectItem = this.items[param1.index];
         this.effect.x = _loc3_.x + 30;
         this.effect.y = _loc3_.y + 45;
      }
      
      protected function onEffectEnd(param1:Event) : void
      {
      }
   }
}

