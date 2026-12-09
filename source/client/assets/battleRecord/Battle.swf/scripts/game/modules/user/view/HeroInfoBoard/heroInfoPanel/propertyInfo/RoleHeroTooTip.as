package game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo
{
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailPropertyTagName;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public class RoleHeroTooTip extends AbToolTipContainer
   {
      
      private var htid:uint;
      
      public var huobanjieshaoValue:Label;
      
      private var dangqianzhuanshengLabel:Label;
      
      private var zhuanshengcishuValue:Label;
      
      private var lineSkin1:UISkin;
      
      private var baqitupoLable:Label;
      
      private var baqitupoValue:Label;
      
      private var shengmingchengzhangLabel:Label;
      
      private var shengmingchengzhangValue:Label;
      
      private var lineSkin2:UISkin;
      
      private var lineSkin3:UISkin;
      
      public function RoleHeroTooTip(param1:UISkin = null)
      {
         super(UIManager.getUISkin("info_bg"));
         this.dangqianzhuanshengLabel = new Label(Globalization.getString("hero.53") + ":",TextFormatLib.greenNormal_12px,[FilterLib.glow_0x272727]);
         this.dangqianzhuanshengLabel.x = 5;
         this.dangqianzhuanshengLabel.y = 5;
         this.addChild(this.dangqianzhuanshengLabel);
         this.zhuanshengcishuValue = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.zhuanshengcishuValue.x = 86;
         this.zhuanshengcishuValue.y = 5;
         this.addChild(this.zhuanshengcishuValue);
         this.lineSkin1 = UIManager.getUISkin("split_line");
         this.lineSkin1.x = 4;
         this.lineSkin1.y = 25;
         this.lineSkin1.width = 130;
         this.lineSkin1.height = 2;
         this.addChild(this.lineSkin1);
         this.baqitupoLable = new Label(Globalization.getString("manlyRoleHero.11") + ":",TextFormatLib.greenNormal_12px,[FilterLib.glow_0x272727]);
         this.baqitupoLable.x = 5;
         this.baqitupoLable.y = 30;
         this.addChild(this.baqitupoLable);
         this.baqitupoValue = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.baqitupoValue.x = 86;
         this.baqitupoValue.y = 30;
         this.addChild(this.baqitupoValue);
         this.shengmingchengzhangLabel = new Label(Globalization.getString("hero.49") + ":",TextFormatLib.greenNormal_12px,[FilterLib.glow_0x272727]);
         this.shengmingchengzhangLabel.x = 5;
         this.shengmingchengzhangLabel.y = 55;
         this.addChild(this.shengmingchengzhangLabel);
         this.shengmingchengzhangValue = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.shengmingchengzhangValue.x = 86;
         this.shengmingchengzhangValue.y = 55;
         this.addChild(this.shengmingchengzhangValue);
         this.lineSkin2 = UIManager.getUISkin("split_line");
         this.lineSkin2.x = 4;
         this.lineSkin2.y = 50;
         this.lineSkin2.width = 130;
         this.lineSkin2.height = 2;
         this.addChild(this.lineSkin2);
         this.lineSkin3 = UIManager.getUISkin("split_line");
         this.lineSkin3.x = 4;
         this.lineSkin3.y = 75;
         this.lineSkin3.width = 130;
         this.lineSkin3.height = 2;
         this.addChild(this.lineSkin3);
         this.mouseChildren = false;
         this.mouseEnabled = false;
         this.huobanjieshaoValue = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],true);
         this.huobanjieshaoValue.x = 7;
         this.huobanjieshaoValue.y = 78;
         this.huobanjieshaoValue.width = 130;
         this.huobanjieshaoValue.multiline = true;
         this.huobanjieshaoValue.wordWrap = true;
         this.addChild(this.huobanjieshaoValue);
         resizeBackGroundSize(140,225);
      }
      
      override public function show(param1:Object = null) : void
      {
         var _loc2_:uint = uint(param1);
         if(_loc2_ != 0)
         {
            if(this.htid == 0 || this.htid != _loc2_)
            {
               this.htid = _loc2_;
               this.refresh();
            }
         }
      }
      
      private function refresh() : void
      {
         if(MainData.getInstance().groupData.roleModle)
         {
            this.zhuanshengcishuValue.text = MainData.getInstance().groupData.roleModle.transfer_num + Globalization.getString("hero.46");
            this.baqitupoValue.text = MainData.getInstance().groupData.roleModle.territoryLv + Globalization.getString("manlyRoleHero.10");
         }
         this.huobanjieshaoValue.text = HeroDataUtil.getHeroDes(this.htid);
         var _loc1_:XML = HeroDataUtil.getElementPropertyById(this.htid);
         if(Boolean(_loc1_) && _loc1_.attribute(HeroDetailPropertyTagName.hpIcs).toString() != "")
         {
            this.shengmingchengzhangValue.text = "+" + _loc1_.attribute(HeroDetailPropertyTagName.hpIcs).toString();
         }
         resizeBackGroundSize(140,this.huobanjieshaoValue.y + this.huobanjieshaoValue.height + 5);
      }
   }
}

