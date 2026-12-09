package game.modules.task.view.com
{
   import game.modules.task.model.TaskTools;
   import game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo.HeroSingleHeadImg;
   import game.xmlParsers.user.TitleManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.infoMC.MoneyInfo;
   import mmo.ui.control.label.Label;
   import mmo.ui.control.slot.Slot;
   import util.Globalization;
   
   public class RewardPane extends UISprite
   {
      
      private var lblweiwang:Label;
      
      private var lblchenhao:Label;
      
      private var lblbeiliT:Label;
      
      private var lblyueliT:Label;
      
      private var lblshiwu:Label;
      
      private var lblReward:Label;
      
      private var lbljiangliwupin:Label;
      
      private var wupinArr:Array;
      
      private var beiliInfo:MoneyInfo;
      
      private var yueliInfo:MoneyInfo;
      
      private var lbljianglihuoban:Label;
      
      private var jingyanInfo:MoneyInfo;
      
      private var friendInfo:HeroSingleHeadImg;
      
      private var lblTitle:Label;
      
      public function RewardPane()
      {
         super();
         this.lblReward = new Label("[" + Globalization.wangchenjiangli + "]",TextFormatLib.format_0xFFB932_12px);
         this.lbljianglihuoban = new Label("[" + Globalization.getString("Globalization.359") + "]",TextFormatLib.format_0xFFB932_12px);
         addChild(this.lbljianglihuoban);
         this.lblweiwang = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lblchenhao = new Label("[" + Globalization.getString("Gl.52") + "]",TextFormatLib.format_0xFFB932_12px);
         this.lblTitle = new Label("",TextFormatLib.format_0xFFB932_12px);
         this.lblTitle.textColor = 16737792;
         this.lblshiwu = new Label("",TextFormatLib.white_12px);
         this.lbljiangliwupin = new Label("[" + Globalization.getString("Globalization.360") + "]",TextFormatLib.format_0xFFB932_12px);
         this.beiliInfo = new MoneyInfo(Globalization.beili,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],"0",TextFormatLib.format_Verdana_0xFFFFFF_11px,[],106);
         addChild(this.beiliInfo);
         this.yueliInfo = new MoneyInfo(Globalization.yueli,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],"0",TextFormatLib.format_Verdana_0xFFFFFF_11px,[],106);
         addChild(this.yueliInfo);
         this.jingyanInfo = new MoneyInfo(Globalization.jingyan,TextFormatLib.format_0xFFB932_12px,[FilterLib.glow_0x272727],"0",TextFormatLib.format_Verdana_0xFFFFFF_11px,[],106);
         addChild(this.jingyanInfo);
         addChild(this.lblweiwang);
         addChild(this.lblchenhao);
         addChild(this.lblReward);
         addChild(this.lblshiwu);
         addChild(this.lbljiangliwupin);
         addChild(this.lblTitle);
         this.wupinArr = [];
         this.beiliInfo.x = this.lblReward.width + 5;
         this.yueliInfo.x = this.beiliInfo.x + this.beiliInfo.width + 5;
         this.jingyanInfo.x = this.yueliInfo.x + this.yueliInfo.width + 5;
         this.lblTitle.y = this.lblchenhao.y = this.lbljiangliwupin.y = this.lbljianglihuoban.y = 45;
         this.lbljianglihuoban.x = 257;
         this.lblchenhao.x = this.lbljianglihuoban.x;
         this.lblTitle.x = this.lblchenhao.x + 50;
         this.friendInfo = new HeroSingleHeadImg();
         addChild(this.friendInfo);
         this.friendInfo.x = this.lbljianglihuoban.x + 70;
         this.friendInfo.y = 32;
      }
      
      public function initData(param1:int) : void
      {
         var _loc7_:int = 0;
         var _loc8_:Slot = null;
         var _loc2_:int = TaskTools.getRewardBeiLi(param1);
         this.beiliInfo.setTxt(_loc2_.toString());
         _loc2_ = TaskTools.getRewardYueLi(param1);
         this.yueliInfo.setTxt(_loc2_.toString());
         _loc2_ = TaskTools.getRewardJingYan(param1);
         this.jingyanInfo.setTxt(_loc2_.toString());
         var _loc3_:Array = TaskTools.getRewardWupinList(param1);
         var _loc4_:int = 80;
         if(_loc3_.length)
         {
            _loc7_ = 0;
            while(_loc7_ < _loc3_.length)
            {
               _loc8_ = _loc3_[_loc7_];
               _loc8_.y = 32;
               _loc8_.x = _loc4_ + _loc7_ * 55;
               addChild(_loc8_);
               this.wupinArr.push(_loc8_);
               _loc7_++;
            }
         }
         var _loc5_:int = TaskTools.getRewardHuoban(param1);
         if(_loc5_)
         {
            this.friendInfo.tid = _loc5_;
            this.friendInfo.visible = true;
            this.lbljianglihuoban.visible = true;
         }
         else
         {
            this.lbljianglihuoban.visible = false;
            this.friendInfo.visible = false;
         }
         var _loc6_:int = TaskTools.getRewardChengHao(param1);
         if(_loc6_)
         {
            this.lblchenhao.visible = true;
            this.lblTitle.visible = true;
            this.lblTitle.text = "[" + TitleManager.getInstance().getTitleNameByID(_loc6_).titleName + "]";
         }
         else
         {
            this.lblchenhao.visible = false;
            this.lblTitle.visible = false;
         }
      }
      
      public function clear() : void
      {
         var _loc1_:UISprite = null;
         for each(_loc1_ in this.wupinArr)
         {
            this.removeChild(_loc1_);
            _loc1_.dispose();
         }
         this.wupinArr.length = 0;
      }
   }
}

