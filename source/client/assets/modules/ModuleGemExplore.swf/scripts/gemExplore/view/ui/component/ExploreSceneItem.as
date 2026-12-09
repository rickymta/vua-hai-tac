package gemExplore.view.ui.component
{
   import flash.display.Sprite;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.container.UIBox;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import mmo.ui.control.slot.SlotTemplete;
   
   public class ExploreSceneItem extends UISprite
   {
      
      public var bg:UISkin;
      
      private var _sceneIcon:Icon;
      
      private var _sceneName:Label;
      
      private var _gemContainer:Sprite;
      
      private var _gemBox:UIBox;
      
      private var _sceneDesc:Label;
      
      public function ExploreSceneItem()
      {
         super();
         this.bg = UIManager.getUISkin("bg_hero_normal");
         this.bg.setSize(530,110);
         this.addChild(this.bg);
         this._sceneIcon = new Icon();
         this._sceneIcon.x = 11;
         this._sceneIcon.y = 7;
         this.addChild(this._sceneIcon);
         this._sceneName = new Label("",TextFormatLib.format_0xffb932_12px,null,true);
         this._sceneName.width = 100;
         this._sceneName.autoSize = TextFieldAutoSize.CENTER;
         this._sceneName.y = this._sceneIcon.y + 80;
         this.addChild(this._sceneName);
         this._gemContainer = new Sprite();
         this._gemContainer.x = 114;
         this.addChild(this._gemContainer);
         this._gemBox = new UIBox();
         this._gemBox.lineMaxChildrenNumber = 7;
         this._gemBox.rowSpace = 12;
         this._gemBox.lineSpace = 4;
         this._gemContainer.addChild(this._gemBox);
         this._sceneDesc = new Label("",TextFormatLib.format_0xFFED89_12px);
         this._gemContainer.addChild(this._sceneDesc);
      }
      
      public function setSceneInfo(param1:String, param2:String, param3:Array, param4:String) : void
      {
         var _loc6_:int = 0;
         var _loc7_:int = 0;
         var _loc8_:Slot = null;
         var _loc9_:SlotTemplete = null;
         this.clearAllChild(this._gemBox);
         var _loc5_:String = UrlManager.getGemExploreUrl(param1);
         this._sceneIcon.setData(_loc5_);
         this._sceneName.text = param2 ? param2 : "";
         if(param3 != null && param3.length != 0)
         {
            _loc6_ = int(param3.length);
            for each(_loc7_ in param3)
            {
               _loc8_ = new Slot();
               _loc9_ = new SlotTemplete();
               _loc9_.tempID = _loc7_;
               _loc8_.setItem(_loc9_,false,false,false,false);
               this._gemBox.addChild(_loc8_);
            }
         }
         this._sceneDesc.text = param4 ? param4 : "";
         this._sceneDesc.y = this._gemBox.y + this._gemBox.height;
         this.bg.height = this._gemBox.numChildren > this._gemBox.lineMaxChildrenNumber ? this._gemContainer.y + this._gemContainer.height + 16 : 110;
         this._gemContainer.y = this.bg.height - this._gemContainer.height >> 1;
      }
   }
}

