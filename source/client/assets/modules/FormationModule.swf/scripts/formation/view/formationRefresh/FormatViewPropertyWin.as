package formation.view.formationRefresh
{
   import flash.display.Sprite;
   import game.data.formation.FormationData;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.scrollPane.ScrollPane;
   import mmo.ui.control.window.PopUpWindow;
   import util.Globalization;
   
   public class FormatViewPropertyWin extends PopUpWindow
   {
      
      public static const NAME:String = "formatViewPropertyPanel";
      
      private static const WIDTH:int = 650;
      
      private static const HEIGHT:int = 391;
      
      private var _properyScroll:ScrollPane;
      
      private var _propertyLayer:Sprite;
      
      public function FormatViewPropertyWin(param1:int = 100, param2:int = 100, param3:UISkin = null, param4:Boolean = true)
      {
         super(WIDTH,HEIGHT);
         this.isLive = false;
         this.title = Globalization.getString("treasureSmith.61");
         var _loc5_:UISkin = UIManager.getUISkin("group_bg");
         _loc5_.x = 5;
         _loc5_.y = 1;
         _loc5_.setSize(630,340);
         pane.addChild(_loc5_);
         this._properyScroll = new ScrollPane(610,320);
         this._properyScroll.x = 14;
         this._properyScroll.y = 6;
         pane.addChild(this._properyScroll);
         this._propertyLayer = new Sprite();
         this._properyScroll.addToPane(this._propertyLayer);
      }
      
      public function setSmithProperty(param1:FormationData) : void
      {
         var _loc5_:FoematViewPropertyMc = null;
         var _loc6_:Array = null;
         if(param1 == null)
         {
            return;
         }
         var _loc2_:Array = param1.viewProperties;
         var _loc3_:int = 0;
         var _loc4_:int = 0;
         while(_loc4_ < 8)
         {
            _loc5_ = new FoematViewPropertyMc();
            _loc6_ = _loc2_[_loc4_].split("|");
            _loc5_.setPropetyData(_loc4_ + 1,_loc6_);
            _loc5_.y = _loc3_;
            _loc3_ = _loc5_.y + _loc5_.height + 4;
            this._propertyLayer.addChild(_loc5_);
            _loc4_++;
         }
      }
      
      override public function get posHeight() : Number
      {
         return HEIGHT;
      }
   }
}

