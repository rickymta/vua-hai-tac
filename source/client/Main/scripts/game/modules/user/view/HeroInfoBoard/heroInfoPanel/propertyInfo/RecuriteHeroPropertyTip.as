package game.modules.user.view.HeroInfoBoard.heroInfoPanel.propertyInfo
{
   import game.data.MainData;
   import game.data.group.HeroDataUtil;
   import game.data.group.HeroDetailData;
   import game.items.ItemManager;
   import game.items.ItemQualityInfo;
   import game.items.framework.interfaces.IBasicInterface;
   import game.items.framework.items.DevilFruit;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import game.modules.chat.msgInfo.MessageReceive;
   import mmo.ext.filter.FilterLib;
   import mmo.ext.font.TextFormatLib;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.customTooltip.AbToolTipContainer;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public final class RecuriteHeroPropertyTip extends AbToolTipContainer
   {
      
      public var lineSkin1:UISkin;
      
      public var lineSkin2:UISkin;
      
      public var zhuanshengchengLabel:Label;
      
      public var dangqianzhuanshengLabel:Label;
      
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
      
      public var emeguoshiLabel:Label;
      
      public var emeguoshiValue:Label;
      
      public function RecuriteHeroPropertyTip(param1:UISkin = null)
      {
         super(UIManager.getUISkin("info_bg"));
         resizeBackGroundSize(140,200);
         this.addUI();
         this.mouseChildren = false;
         this.mouseEnabled = false;
      }
      
      override public function show(param1:Object = null) : void
      {
         var _loc2_:HeroDetailData = HeroDetailData(param1);
         this.refresh(_loc2_);
      }
      
      private function refresh(param1:HeroDetailData) : void
      {
         var index:int = 0;
         var xml:XML = null;
         var devilXml:IBasicInterface = null;
         var txt:String = null;
         var color:String = null;
         var i:int = 0;
         var model:HeroDetailData = param1;
         if(!model.isRole)
         {
            this.zhuanshengcishuValue.text = model.rebirthNum + Globalization.getString("hero.46");
            this.liliangValue.text = "+" + model.strengthPalingenesis.toString();
            this.minjieValue.text = "+" + model.agilePalingenesis.toString();
            this.zhiliValue.text = "+" + model.intelligencePalingenesis.toString();
            this.huobanjieshaoValue.text = HeroDataUtil.getHeroDes(model.htid);
            index = MainData.getInstance().tavernData.recruitHerosList.indexOf(model);
            if(index != -1)
            {
               if(model.devilFruitList.length == 0)
               {
                  xml = XmlManager.heroTemplete.elements().(@htid == model.htid)[0];
                  if(xml.@devilApple != "0")
                  {
                     devilXml = ItemManager.getInstance().getItemTemplate(xml.@devilApple);
                     this.emeguoshiLabel.visible = true;
                     this.emeguoshiValue.visible = true;
                     this.emeguoshiLabel.y = this.huobanjieshaoValue.y + this.huobanjieshaoValue.height + 5;
                     this.emeguoshiValue.y = this.emeguoshiLabel.y + 24;
                     txt = "";
                     color = "";
                     color = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(devilXml.quality));
                     txt = StringUtil.substitute("<font color = \'{0}\'>{1} +{2}</font>",color,devilXml.name,0);
                     this.emeguoshiValue.htmlText = txt;
                     resizeBackGroundSize(140,this.emeguoshiValue.y + this.emeguoshiValue.height + 5);
                  }
                  else
                  {
                     this.emeguoshiLabel.visible = false;
                     this.emeguoshiValue.visible = false;
                     resizeBackGroundSize(140,this.huobanjieshaoValue.y + this.huobanjieshaoValue.height + 5);
                  }
               }
               else
               {
                  this.emeguoshiLabel.visible = true;
                  this.emeguoshiValue.visible = true;
                  this.emeguoshiLabel.y = this.huobanjieshaoValue.y + this.huobanjieshaoValue.height + 5;
                  this.emeguoshiValue.y = this.emeguoshiLabel.y + 24;
                  txt = "";
                  color = "";
                  i = 0;
                  while(i < model.devilFruitList.length)
                  {
                     color = MessageReceive.parseColor(ItemQualityInfo.getQualityColor(DevilFruit(model.devilFruitList[i]).quality));
                     txt += StringUtil.substitute("<font color = \'{0}\'>{1} +{2}</font>",color,DevilFruit(model.devilFruitList[i]).name,DevilFruit(model.devilFruitList[i]).level) + "\n";
                     i++;
                  }
                  this.emeguoshiValue.htmlText = txt;
                  resizeBackGroundSize(140,this.emeguoshiValue.y + this.emeguoshiValue.height + 5);
               }
            }
            else
            {
               this.emeguoshiLabel.visible = false;
               this.emeguoshiValue.visible = false;
               resizeBackGroundSize(140,this.huobanjieshaoValue.y + this.huobanjieshaoValue.height + 5);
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
         this.meicizhuanshengLabel = new Label(Globalization.getString("hero.51"),TextFormatLib.greenNormal_12px,[FilterLib.glow_0x272727]);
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
         this.huobanjieshaoLabel = new Label(Globalization.getString("hero.52"),TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.huobanjieshaoLabel.x = 6;
         this.huobanjieshaoLabel.y = 155;
         this.addChild(this.huobanjieshaoLabel);
         this.huobanjieshaoValue = new Label("",TextFormatLib.format_0xFFED89_12px,[FilterLib.glow_0x272727],true);
         this.huobanjieshaoValue.x = 7;
         this.huobanjieshaoValue.y = 174;
         this.huobanjieshaoValue.width = 130;
         this.huobanjieshaoValue.multiline = true;
         this.huobanjieshaoValue.wordWrap = true;
         this.addChild(this.huobanjieshaoValue);
         this.emeguoshiLabel = new Label(Globalization.getString("deputyPet.54"),TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.emeguoshiLabel.x = 6;
         this.emeguoshiLabel.visible = false;
         this.addChild(this.emeguoshiLabel);
         this.emeguoshiValue = new Label("",TextFormatLib.format_0x00a8ff_12px,[FilterLib.glow_0x272727]);
         this.emeguoshiValue.x = 7;
         this.emeguoshiValue.visible = false;
         this.addChild(this.emeguoshiValue);
      }
   }
}

