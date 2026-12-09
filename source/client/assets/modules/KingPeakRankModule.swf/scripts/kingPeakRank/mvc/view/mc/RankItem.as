package kingPeakRank.mvc.view.mc
{
   import flash.events.MouseEvent;
   import flash.text.TextFieldAutoSize;
   import game.manager.UIManager;
   import kingPeakRank.mvc.proxy.data.RankItemVO;
   import kingPeakRank.mvc.utils.KingPeakRankUtil;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   
   public class RankItem extends UISprite
   {
      
      public var rank_txt:Label;
      
      public var name_sprite:UISprite;
      
      public var name_txt:Label;
      
      public var value_txt:Label;
      
      private var overbg:UISkin;
      
      public var selectbg:UISkin;
      
      private var _enable:Boolean;
      
      public function RankItem()
      {
         super();
         this.rank_txt = new Label("",TextFormatLib.white_12px,[FilterLib.glow_0x272727]);
         this.rank_txt.autoSize = TextFieldAutoSize.CENTER;
         this.rank_txt.x = 0;
         this.rank_txt.width = 40;
         addChild(this.rank_txt);
         this.name_sprite = new UISprite();
         this.name_sprite.x = 37;
         addChild(this.name_sprite);
         this.name_txt = new Label("",TextFormatLib.white_12px,[FilterLib.glow_0x272727]);
         this.name_txt.autoSize = TextFieldAutoSize.CENTER;
         this.name_txt.x = 0;
         this.name_txt.width = 110;
         this.name_sprite.addChild(this.name_txt);
         this.value_txt = new Label("",TextFormatLib.white_12px,[FilterLib.glow_0x272727]);
         this.value_txt.autoSize = TextFieldAutoSize.CENTER;
         this.value_txt.x = 140;
         this.value_txt.width = 65;
         addChild(this.value_txt);
         this.selectbg = UIManager.getUISkin("selected_general");
         this.selectbg.setSize(218,24);
         this.selectbg.x = -2;
         this.selectbg.y = -2;
         if(this.isShowToolTip)
         {
         }
      }
      
      public function get isShowToolTip() : Boolean
      {
         return true;
      }
      
      private function rollOverHandler(param1:MouseEvent = null) : void
      {
         this.overbg = this.overbg || UIManager.getUISkin("focus_general");
         this.overbg.setSize(214,20);
         this.overbg.x = 0;
         this.overbg.y = 0;
         this.overbg.parent || addChild(this.overbg);
      }
      
      private function rollOutHandler(param1:MouseEvent = null) : void
      {
         this.overbg && this.overbg.parent && removeChild(this.overbg);
      }
      
      public function clearInfo() : void
      {
         this.name = "";
         this.rank_txt.text = "";
         this.name_txt.text = "";
         this.name_sprite.unSetToolTip();
         this.value_txt.text = "";
         this.setSelect(false);
      }
      
      public function setData(param1:int, param2:int, param3:RankItemVO, param4:int) : void
      {
         this.name = "" + param2;
         this.rank_txt.text = "" + int(param2 + 1 + 10 * (param4 - 1));
         this.name_txt.text = param3.uname;
         this.name_sprite.setToolTip(param3.server_name);
         this.value_txt.text = "" + this.getValue(param1,param3);
      }
      
      private function getValue(param1:int, param2:RankItemVO) : uint
      {
         switch(param1)
         {
            case KingPeakRankUtil.TAB_DAY_CONTRIBUTION:
               return param2.send_popular_num;
            case KingPeakRankUtil.TAB_DAY_PLAYER_POPULARITY:
               return param2.popular_today;
            case KingPeakRankUtil.TAB_TOTAL_PLAYER_POPULARITY:
               return param2.popular_all;
            default:
               return 0;
         }
      }
      
      public function setSelect(param1:Boolean) : void
      {
      }
      
      override public function dispose() : void
      {
         super.dispose();
      }
      
      override public function get width() : Number
      {
         return 214;
      }
      
      override public function get height() : Number
      {
         return 20;
      }
   }
}

