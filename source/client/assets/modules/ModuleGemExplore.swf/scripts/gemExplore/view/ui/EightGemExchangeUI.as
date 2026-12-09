package gemExplore.view.ui
{
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class EightGemExchangeUI extends GemExchangeBottomBase
   {
      
      private var _consumePointLabel:Label;
      
      private var _totalPointLabel:Label;
      
      private var _consumeCreamLabel:Label;
      
      private var _totalCreamLabel:Label;
      
      private var _curPoint:Number;
      
      private var _curCream:Number;
      
      public function EightGemExchangeUI()
      {
         super();
         this._totalPointLabel = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._totalPointLabel.x = 12;
         this._totalPointLabel.y = 100;
         this.addChild(this._totalPointLabel);
         this._consumePointLabel = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._consumePointLabel.x = 152;
         this._consumePointLabel.y = 100;
         this.addChild(this._consumePointLabel);
         this._consumeCreamLabel = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._consumeCreamLabel.x = 152;
         this._consumeCreamLabel.y = 120;
         this.addChild(this._consumeCreamLabel);
         this._totalCreamLabel = new Label("",TextFormatLib.format_0xFFB932_12px);
         this._totalCreamLabel.x = 12;
         this._totalCreamLabel.y = 120;
         this.addChild(this._totalCreamLabel);
      }
      
      public function updateExchangePoint(param1:Number, param2:Number) : void
      {
         this._curPoint = param1;
         this._curCream = param2;
         this._totalPointLabel.text = StringUtil.substitute(Globalization.getString("explore.99"),param1);
         this._totalCreamLabel.text = StringUtil.substitute(Globalization.getString("explore.124"),param2);
      }
      
      override public function setDefaultUI() : void
      {
         desc1.text = Globalization.getString("explore.100");
         desc2.text = Globalization.getString("explore.101");
         equal.x = 130;
         desc2.y = desc1.y + desc1.height + 3;
         this._totalPointLabel.text = StringUtil.substitute(Globalization.getString("explore.99"),this._curPoint);
         this._totalCreamLabel.text = StringUtil.substitute(Globalization.getString("explore.124"),this._curCream);
      }
      
      override public function updateData() : void
      {
         this._consumePointLabel.text = StringUtil.substitute(Globalization.getString("explore.97"),targetGem.needPoint);
         this._consumeCreamLabel.text = StringUtil.substitute(Globalization.getString("explore.125"),targetGem.needGemCream);
      }
   }
}

