package allBlue.view.component
{
   import com.greensock.TweenLite;
   import flash.display.Sprite;
   import game.manager.UIManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.button.ImgButton;
   
   public class GatherMc extends UISprite
   {
      
      public var id:int;
      
      public var surBellyNum:int;
      
      public var surGoldNum:int;
      
      private var _isSelect:Boolean;
      
      public var materialBtn:ImgButton;
      
      private var _collectParentCon:Sprite;
      
      private var _collectContainer:Sprite;
      
      public var bellyBtn:ImgButton;
      
      public var littleGoldBtn:ImgButton;
      
      public var moreGoldBtn:ImgButton;
      
      public function GatherMc(param1:String)
      {
         super();
         this.materialBtn = new ImgButton(UIManager.getMultiUISkin(param1));
         this.materialBtn.alpha = 0;
         this.addChild(this.materialBtn);
         this._collectParentCon = new Sprite();
         this._collectParentCon.scaleX = 0.5;
         this._collectParentCon.scaleY = 0.5;
         this._collectParentCon.visible = false;
         this.addChild(this._collectParentCon);
         this._collectContainer = new Sprite();
         this._collectParentCon.addChild(this._collectContainer);
         var _loc2_:UISkin = UIManager.getUISkin("collectCircle");
         this._collectContainer.addChild(_loc2_);
         this.bellyBtn = new ImgButton(UIManager.getMultiUISkin("bellyCollectBtn"));
         this.bellyBtn.x = 27;
         this.bellyBtn.y = 96;
         this._collectContainer.addChild(this.bellyBtn);
         this.littleGoldBtn = new ImgButton(UIManager.getMultiUISkin("littleGoldBtn"));
         this.littleGoldBtn.x = 96;
         this.littleGoldBtn.y = 28;
         this._collectContainer.addChild(this.littleGoldBtn);
         this.moreGoldBtn = new ImgButton(UIManager.getMultiUISkin("moreGoldBtn"));
         this.moreGoldBtn.x = 164;
         this.moreGoldBtn.y = this.bellyBtn.y;
         this._collectContainer.addChild(this.moreGoldBtn);
         this._collectParentCon.x = this.materialBtn.width / 2;
         this._collectParentCon.y = this.materialBtn.height / 2;
         this._collectContainer.x = -this._collectParentCon.x + (this.materialBtn.width - _loc2_.width >> 1);
         this._collectContainer.y = -this._collectParentCon.y + (this.materialBtn.height - _loc2_.height >> 1);
      }
      
      public function set isSelect(param1:Boolean) : void
      {
         this._isSelect = param1;
         this._collectParentCon.visible = param1;
         if(param1)
         {
            TweenLite.to(this._collectParentCon,0.5,{
               "scaleX":1,
               "scaleY":1
            });
         }
         else
         {
            TweenLite.to(this._collectParentCon,0.5,{
               "scaleX":0.5,
               "scaleY":0.5
            });
         }
      }
   }
}

