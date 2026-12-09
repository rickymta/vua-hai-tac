package allBlue.view.component
{
   import flash.events.MouseEvent;
   import flash.geom.Point;
   import game.items.ItemManager;
   import game.items.framework.items.Fish;
   import game.items.framework.templates.Template_Fish;
   import game.manager.UIManager;
   import game.manager.UrlManager;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.container.Icon;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.IconInfoMC;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class FishInfoItem extends UISprite
   {
      
      private var _fishIcon:Icon;
      
      private var _useLabel:Label;
      
      private var _outputLabel:Label;
      
      public function FishInfoItem()
      {
         super();
         var _loc1_:UISkin = UIManager.getUISkin("split_line");
         _loc1_.width = 370;
         _loc1_.y = 54;
         this.addChild(_loc1_);
         this._fishIcon = new Icon();
         this._fishIcon.x = 18;
         this._fishIcon.y = 4;
         this.addChild(this._fishIcon);
         this._useLabel = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._useLabel.x = 74;
         this._useLabel.y = 24;
         this._useLabel.width = 154;
         this._useLabel.autoSize = "center";
         this.addChild(this._useLabel);
         this._outputLabel = new Label("",TextFormatLib.format_verdana_0xffed89_12px);
         this._outputLabel.x = 230;
         this._outputLabel.y = 24;
         this._outputLabel.width = 146;
         this._outputLabel.autoSize = "center";
         this.addChild(this._outputLabel);
      }
      
      public function setData(param1:int, param2:String) : void
      {
         var useTxt:String;
         var fishTemp:Template_Fish = null;
         var onRollHandler:Function = null;
         var fishId:int = param1;
         var fishIconUrl:String = param2;
         onRollHandler = function(param1:MouseEvent):void
         {
            var _loc2_:Point = null;
            switch(param1.type)
            {
               case MouseEvent.ROLL_OVER:
                  IconInfoMC.setContent(fishTemp);
                  _loc2_ = _fishIcon.localToGlobal(new Point(48,0));
                  IconInfoMC.show(_loc2_,180);
                  break;
               case MouseEvent.ROLL_OUT:
                  IconInfoMC.hide();
            }
         };
         this._fishIcon.setData(UrlManager.getAllBlueIMG(fishIconUrl));
         fishTemp = ItemManager.getInstance().getItemTemplate(String(fishId)) as Template_Fish;
         useTxt = fishTemp.type == Fish.FISH_FEED ? StringUtil.substitute(Globalization.getString("allBlueFish.39"),fishTemp.feedGetValue) : Globalization.getString("allBlueFish.40");
         this._useLabel.text = useTxt;
         this._outputLabel.text = StringUtil.substitute(Globalization.getString("allBlueFish.41"),fishTemp.getNum);
         this._fishIcon.addEventListener(MouseEvent.ROLL_OVER,onRollHandler);
         this._fishIcon.addEventListener(MouseEvent.ROLL_OUT,onRollHandler);
      }
   }
}

