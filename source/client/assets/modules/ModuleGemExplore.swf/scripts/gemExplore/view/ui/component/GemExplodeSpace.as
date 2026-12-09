package gemExplore.view.ui.component
{
   import flash.display.Sprite;
   import flash.text.TextFormatAlign;
   import game.manager.UIManager;
   import gemExplore.util.ExploreUtil;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.button.ImgButton;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class GemExplodeSpace extends Sprite
   {
      
      private var _space:int;
      
      private var _isSelect:Boolean;
      
      private var _spaceBtn:ImgButton;
      
      private var _selectBg:UISkin;
      
      private var _costLabel:Label;
      
      public function GemExplodeSpace(param1:int)
      {
         super();
         this._selectBg = UIManager.getUISkin("select_mask");
         this._selectBg.setSize(122,96);
         if(param1 == 0)
         {
            this._space = 3;
         }
         else if(param1 == 1)
         {
            this._space = 5;
         }
         else if(param1 == 2)
         {
            this._space = 7;
         }
         else if(param1 == 3)
         {
            this._space = ExploreUtil.EXPLODE_SIZE;
         }
         var _loc2_:Array = ExploreUtil.getExplodeImgBySpace(this._space);
         this._spaceBtn = new ImgButton(UIManager.getMultiUISkin(_loc2_[0]));
         this._spaceBtn.x = _loc2_[1];
         this.addChild(this._spaceBtn);
         var _loc3_:UISkin = UIManager.getUISkin("descBorder");
         _loc3_.width = 119;
         _loc3_.x = 2;
         _loc3_.y = 74;
         this.addChild(_loc3_);
         this._costLabel = new Label("",TextFormatLib.format_0xffb932_12px);
         this._costLabel.x = 4;
         this._costLabel.autoSize = TextFormatAlign.CENTER;
         this._costLabel.width = 120;
         this._costLabel.y = 74;
         this.addChild(this._costLabel);
      }
      
      public function get space() : int
      {
         return this._space;
      }
      
      public function get isSelect() : Boolean
      {
         return this._isSelect;
      }
      
      public function set isSelect(param1:Boolean) : void
      {
         this._isSelect = param1;
         if(this._isSelect)
         {
            this.addChildAt(this._selectBg,0);
         }
         else
         {
            this._selectBg.parent && this._selectBg.parent.removeChild(this._selectBg);
         }
      }
      
      public function setCostValue(param1:int) : void
      {
         var _loc3_:String = null;
         var _loc2_:Array = ExploreUtil.getCostBySpace(param1,this._space);
         if(!_loc2_)
         {
            return;
         }
         if(this._space == 3)
         {
            _loc3_ = StringUtil.substitute(Globalization.getString("explore.90"),_loc2_[0]);
         }
         else
         {
            _loc3_ = StringUtil.substitute(Globalization.getString("explore.91"),_loc2_[1]);
         }
         this._costLabel.htmlText = _loc3_;
      }
   }
}

