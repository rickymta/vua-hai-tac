package gemExplore.view.ui
{
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class SevenGemExchangeUI extends GemExchangeBottomBase
   {
      
      private var _consumePointLabel:Label;
      
      private var _totalPointLabel:Label;
      
      private var _curPoint:Number;
      
      public function SevenGemExchangeUI()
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
      }
      
      public function updateExchangePoint(param1:Number) : void
      {
         this._curPoint = param1;
         this._totalPointLabel.text = StringUtil.substitute(Globalization.getString("explore.99"),param1);
      }
      
      override public function setDefaultUI() : void
      {
         desc1.text = Globalization.getString("explore.100");
         desc2.text = Globalization.getString("explore.101");
         equal.x = 130;
         desc2.y = desc1.y + desc1.height + 3;
         this._totalPointLabel.text = StringUtil.substitute(Globalization.getString("explore.99"),this._curPoint);
      }
      
      override public function updateData() : void
      {
         this._consumePointLabel.text = StringUtil.substitute(Globalization.getString("explore.97"),targetGem.needPoint);
      }
   }
}

