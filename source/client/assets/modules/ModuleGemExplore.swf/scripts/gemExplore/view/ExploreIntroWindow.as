package gemExplore.view
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import gemExplore.exploreData.ExploreData;
   import gemExplore.view.ui.component.ExploreSceneItem;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class ExploreIntroWindow extends PopUpWindow
   {
      
      public static const NAME:String = "ExploreIntroWindow";
      
      private var _sceneContainer:Sprite;
      
      private var _sceneArr:Array = [];
      
      public function ExploreIntroWindow()
      {
         super(586,456);
         this.isLive = false;
         this.setTitleImageData(UIManager.getUISkin("title_gemIntro").bitmapData);
         this.initUI();
      }
      
      private function initUI() : void
      {
         pane.x = 10;
         var _loc1_:UISkin = UIManager.getUISkin("intro_bg");
         _loc1_.setSize(564,405);
         pane.addChild(_loc1_);
         var _loc2_:Sprite = new Sprite();
         pane.addChild(_loc2_);
         var _loc3_:Label = new Label(Globalization.getString("explore.29"),TextFormatLib.format_0xebce82_14px,null,true);
         _loc3_.y = 4;
         _loc3_.width = 104;
         _loc3_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.addChild(_loc3_);
         var _loc4_:UISkin = UIManager.getUISkin("split_vertical_short");
         _loc4_.x = 104;
         _loc4_.y = _loc3_.y;
         _loc2_.addChild(_loc4_);
         var _loc5_:Label = new Label(Globalization.getString("explore.30"),TextFormatLib.format_0xebce82_14px,null,true);
         _loc5_.x = _loc4_.x + _loc4_.width;
         _loc5_.y = _loc4_.y;
         _loc5_.width = 450;
         _loc5_.autoSize = TextFieldAutoSize.CENTER;
         _loc2_.addChild(_loc5_);
         var _loc6_:ScrollPane = new ScrollPane(550,360);
         _loc6_.x = 8;
         _loc6_.y = 34;
         pane.addChild(_loc6_);
         this._sceneContainer = new Sprite();
         _loc6_.addToPane(this._sceneContainer);
         this.setSceneData(ExploreData.instance.getExploreIntroInfo());
      }
      
      private function setSceneData(param1:Array) : void
      {
         var _loc2_:int = 0;
         var _loc3_:ExploreSceneItem = null;
         var _loc4_:Object = null;
         var _loc5_:int = 0;
         if(param1 != null && param1.length != 0)
         {
            _loc2_ = int(param1.length);
            _loc5_ = 0;
            while(_loc5_ < _loc2_)
            {
               _loc3_ = this._sceneArr[_loc5_] ? this._sceneArr[_loc5_] : new ExploreSceneItem();
               this._sceneArr.push(_loc3_);
               _loc4_ = param1[_loc5_];
               _loc3_.setSceneInfo(_loc4_.iconUrl,_loc4_.sceneName,_loc4_.dropIds,_loc4_.sceneDesc);
               if(_loc5_ == 0)
               {
                  _loc3_.y = 0;
               }
               else
               {
                  _loc3_.y = this._sceneArr[_loc5_ - 1].y + this._sceneArr[_loc5_ - 1].bg.height + 4;
               }
               this._sceneContainer.addChild(_loc3_);
               _loc5_++;
            }
         }
      }
      
      override public function get posHeight() : Number
      {
         return 456;
      }
   }
}

