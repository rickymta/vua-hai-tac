package game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo
{
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.data.group.HeroDetailPropertyTagName;
   import game.manager.UIManager;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import util.Globalization;
   
   public final class HeroPropertyToolTip extends AbToolTipContainer
   {
      
      public var lineSkin1:UISkin;
      
      public var lineSkin2:UISkin;
      
      public var lineSkin3:UISkin;
      
      public var zhuanshengchengLabel:Label;
      
      public var dangqianzhuanshengLabel:Label;
      
      public var shengmingchengzhangTitle:Label;
      
      public var shengmingchengzhangLabel:Label;
      
      public var shengmingchengzhangValue:Label;
      
      public var zhuanshengcishuValue:Label;
      
      public var liliangValue:Label;
      
      public var liliangLabel:Label;
      
      public var minjieValue:Label;
      
      public var zhiliLabel:Label;
      
      public var meicizhuanshengLabel:Label;
      
      public var minjieLabel:Label;
      
      public var zhiliValue:Label;
      
      public var huobanjieshaoLabel:Label;
      
      public var huobanjieshaoValue:Label;
      
      private var htid:uint;
      
      public function HeroPropertyToolTip(param1:UISkin = null)
      {
         super(UIManager.getUISkin("info_bg"));
         resizeBackGroundSize(140,200);
         this.addUI();
         this.mouseChildren = false;
         this.mouseEnabled = false;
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
         var _loc2_:XML = null;
         var _loc1_:HeroDetailData = MainData.getInstance().groupData.indexHeroByHtid(this.htid);
         if(!_loc1_)
         {
            _loc1_ = new HeroDetailData({"htid":this.htid},null,true);
         }
         if(!_loc1_.isRole)
         {
            this.zhuanshengcishuValue.text = _loc1_.rebirthNum + Globalization.getString("hero.46");
            this.liliangValue.text = "+" + _loc1_.strengthPalingenesis.toString();
            this.minjieValue.text = "+" + _loc1_.agilePalingenesis.toString();
            this.zhiliValue.text = "+" + _loc1_.intelligencePalingenesis.toString();
            this.huobanjieshaoValue.text = HeroDataUtil.getHeroDes(this.htid);
            resizeBackGroundSize(140,this.huobanjieshaoValue.y + this.huobanjieshaoValue.height + 5);
            _loc2_ = HeroDataUtil.getElementPropertyById(this.htid);
            if(Boolean(_loc2_) && _loc2_.attribute(HeroDetailPropertyTagName.hpIcs).toString() != "")
            {
               this.shengmingchengzhangValue.text = "+" + _loc2_.attribute(HeroDetailPropertyTagName.hpIcs).toString();
            }
         }
      }
      
      private function addUI() : void
      {
         this.lineSkin1 = UIManager.getUISkin("split_line");
         this.lineSkin1.x = 4;
         this.lineSkin1.y = 50;
         this.lineSkin1.width = 130;
         this.lineSkin1.height = 2;
         this.addChild(this.lineSkin1);
         this.lineSkin2 = UIManager.getUISkin("split_line");
         this.lineSkin2.x = 4;
         this.lineSkin2.y = 150;
         this.lineSkin2.width = 130;
         this.lineSkin2.height = 2;
         this.addChild(this.lineSkin2);
         this.lineSkin3 = UIManager.getUISkin("split_line");
         this.lineSkin3.x = 4;
         this.lineSkin3.y = 200;
         this.lineSkin3.width = 130;
         this.lineSkin3.height = 2;
         this.addChild(this.lineSkin3);
         this.zhuanshengchengLabel = new Label("★" + Globalization.getString("hero.47") + "★",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.zhuanshengchengLabel.x = 5;
         this.zhuanshengchengLabel.y = 5;
         this.addChild(this.zhuanshengchengLabel);
         this.dangqianzhuanshengLabel = new Label(Globalization.getString("hero.48") + ":",TextFormatLib.greenNormal_12px,[FilterLib.glow_0x272727]);
         this.dangqianzhuanshengLabel.x = 5;
         this.dangqianzhuanshengLabel.y = 29;
         this.addChild(this.dangqianzhuanshengLabel);
         this.zhuanshengcishuValue = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.zhuanshengcishuValue.x = 86;
         this.zhuanshengcishuValue.y = 29;
         this.addChild(this.zhuanshengcishuValue);
         this.liliangValue = new Label("",TextFormatLib.greenNormal_12px,[FilterLib.glow_0x272727]);
         this.liliangValue.x = 39;
         this.liliangValue.y = 78;
         this.addChild(this.liliangValue);
         this.liliangLabel = new Label(Globalization.getString("trainHero.7") + ":",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.liliangLabel.x = 6;
         this.liliangLabel.y = 78;
         this.addChild(this.liliangLabel);
         this.minjieValue = new Label("",TextFormatLib.greenNormal_12px,[FilterLib.glow_0x272727]);
         this.minjieValue.x = 40;
         this.minjieValue.y = 102;
         this.addChild(this.minjieValue);
         this.zhiliLabel = new Label(Globalization.getString("trainHero.9") + ":",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.zhiliLabel.x = 6;
         this.zhiliLabel.y = 126;
         this.addChild(this.zhiliLabel);
         this.meicizhuanshengLabel = new Label(Globalization.getString("hero.51") + ":",TextFormatLib.greenNormal_12px,[FilterLib.glow_0x272727]);
         this.meicizhuanshengLabel.x = 6;
         this.meicizhuanshengLabel.y = 55;
         this.addChild(this.meicizhuanshengLabel);
         this.minjieLabel = new Label(Globalization.getString("trainHero.8") + ":",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727]);
         this.minjieLabel.x = 6;
         this.minjieLabel.y = 102;
         this.addChild(this.minjieLabel);
         this.zhiliValue = new Label("",TextFormatLib.greenNormal_12px,[FilterLib.glow_0x272727]);
         this.zhiliValue.x = 40;
         this.zhiliValue.y = 126;
         this.addChild(this.zhiliValue);
         this.shengmingchengzhangTitle = new Label("★" + Globalization.getString("hero.50") + "★",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.shengmingchengzhangTitle.x = 5;
         this.shengmingchengzhangTitle.y = 155;
         this.addChild(this.shengmingchengzhangTitle);
         this.shengmingchengzhangLabel = new Label(Globalization.getString("hero.49") + ":",TextFormatLib.greenNormal_12px,[FilterLib.glow_0x272727]);
         this.shengmingchengzhangLabel.x = 6;
         this.shengmingchengzhangLabel.y = 175;
         this.addChild(this.shengmingchengzhangLabel);
         this.shengmingchengzhangValue = new Label("",TextFormatLib.greenNormal_12px,[FilterLib.glow_0x272727]);
         this.shengmingchengzhangValue.x = this.shengmingchengzhangLabel.x + this.shengmingchengzhangLabel.width + 2;
         this.shengmingchengzhangValue.y = 175;
         this.addChild(this.shengmingchengzhangValue);
         this.huobanjieshaoLabel = new Label(Globalization.getString("hero.52") + ":",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.huobanjieshaoLabel.x = 6;
         this.huobanjieshaoLabel.y = 205;
         this.addChild(this.huobanjieshaoLabel);
         this.huobanjieshaoValue = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],true);
         this.huobanjieshaoValue.x = 7;
         this.huobanjieshaoValue.y = 224;
         this.huobanjieshaoValue.width = 130;
         this.huobanjieshaoValue.multiline = true;
         this.huobanjieshaoValue.wordWrap = true;
         this.addChild(this.huobanjieshaoValue);
      }
   }
}

