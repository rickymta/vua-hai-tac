package servicechallengeworship.util
{
   import game.data.skill.HeroSkillInfoADT;
   import game.manager.UIManager;
   import game.manager.XmlManager;
   import mmo.ui.control.UISkin;
   import mmo.ui.control.UISprite;
   import mmo.ui.control.label.Label;
   import mx.utils.StringUtil;
   import util.Globalization;
   
   public class HeroTips extends UISprite
   {
      
      private var spBg:UISkin;
      
      private var nameOwn:Label;
      
      private var lv:Label;
      
      private var normalSkill:Label;
      
      private var skills:Label;
      
      private var hp:Label;
      
      private var wugong:Label;
      
      private var wufang:Label;
      
      private var bigong:Label;
      
      private var bifang:Label;
      
      private var mogong:Label;
      
      private var mofang:Label;
      
      public function HeroTips()
      {
         super();
         this.spBg = UIManager.getUISkin("info_bg");
         this.spBg.setSize(204,160);
         addChild(this.spBg);
         this.lv = new Label("");
         this.lv.x = 10;
         addChild(this.lv);
         this.nameOwn = new Label("");
         this.nameOwn.x = 60;
         addChild(this.nameOwn);
         this.normalSkill = new Label(StringUtil.substitute(""));
         this.normalSkill.x = 10;
         this.normalSkill.y = 20;
         addChild(this.normalSkill);
         this.skills = new Label(StringUtil.substitute(""));
         this.skills.x = 10;
         this.skills.y = 40;
         addChild(this.skills);
         this.hp = new Label("");
         this.hp.x = 10;
         this.hp.y = 60;
         addChild(this.hp);
         var _loc1_:UISkin = UIManager.getUISkin("line2");
         _loc1_.width = 190;
         _loc1_.x = 5;
         _loc1_.y = 85;
         addChild(_loc1_);
         this.wugong = new Label("");
         this.wugong.x = 10;
         this.wugong.y = 90;
         addChild(this.wugong);
         this.wufang = new Label("");
         this.wufang.x = 110;
         this.wufang.y = this.wugong.y;
         addChild(this.wufang);
         this.bigong = new Label("");
         this.bigong.x = 10;
         this.bigong.y = 110;
         addChild(this.bigong);
         this.bifang = new Label("");
         this.bifang.x = this.wufang.x;
         this.bifang.y = this.bigong.y;
         addChild(this.bifang);
         this.mogong = new Label("");
         this.mogong.x = 10;
         this.mogong.y = 130;
         addChild(this.mogong);
         this.mofang = new Label("");
         this.mofang.x = this.wufang.x;
         this.mofang.y = this.mogong.y;
         addChild(this.mofang);
      }
      
      public function setData(param1:Object, param2:String, param3:int) : void
      {
         var heroSkil:HeroSkillInfoADT = null;
         var xml:XML = null;
         var propArr:Array = null;
         var dayProArr:Array = null;
         var t:int = 0;
         var propValue:Number = NaN;
         var nomalSkill:XML = null;
         var bishaSkill:XML = null;
         var obj:Object = param1;
         var name:String = param2;
         var curDay:int = param3;
         heroSkil = new HeroSkillInfoADT();
         heroSkil.htid = obj.htid;
         xml = XmlManager.heroTemplete.elements().(@htid == obj.htid)[0];
         this.lv.text = "Lv" + obj.level;
         if(obj.htid >= 11001 && obj.htid <= 11006)
         {
            this.nameOwn.text = name;
            nomalSkill = XmlManager.skill.elements().(@id == obj.attackSkill)[0];
            this.normalSkill.text = StringUtil.substitute(Globalization.getString("expeditionWorld.62"),nomalSkill.@name);
            bishaSkill = XmlManager.skill.elements().(@id == obj.rageSkill)[0];
            this.skills.text = StringUtil.substitute(Globalization.getString("expeditionWorld.63"),bishaSkill.@name);
         }
         else
         {
            this.nameOwn.text = xml.@name;
            this.normalSkill.text = StringUtil.substitute(Globalization.getString("expeditionWorld.62"),heroSkil.nomalSkill.name);
            this.skills.text = StringUtil.substitute(Globalization.getString("expeditionWorld.63"),heroSkil.killSkill.name);
         }
         propArr = String(XmlManager.conquest_challengeXml.children().attribute("propertyDay")).split(",");
         dayProArr = [];
         t = 0;
         while(t < propArr.length)
         {
            dayProArr.push(String(propArr[t]).split("|"));
            t++;
         }
         if(curDay > propArr.length)
         {
            curDay = int(propArr.length);
         }
         propValue = Number(dayProArr[curDay - 1][1]);
         this.hp.text = StringUtil.substitute(Globalization.getString("expeditionWorld.64"),Math.ceil(obj.maxHp * propValue));
         this.wugong.text = StringUtil.substitute(Globalization.getString("expeditionWorld.65"),Math.ceil(obj.physicalAttackBase * propValue));
         this.wufang.text = StringUtil.substitute(Globalization.getString("expeditionWorld.66"),Math.ceil(obj.physicalDefendBase * propValue));
         this.bigong.text = StringUtil.substitute(Globalization.getString("expeditionWorld.67"),Math.ceil(obj.killAttackBase * propValue));
         this.bifang.text = StringUtil.substitute(Globalization.getString("expeditionWorld.68"),Math.ceil(obj.killDefendBase * propValue));
         this.mogong.text = StringUtil.substitute(Globalization.getString("expeditionWorld.69"),Math.ceil(obj.magicAttackBase * propValue));
         this.mofang.text = StringUtil.substitute(Globalization.getString("expeditionWorld.70"),Math.ceil(obj.magicDefendBase * propValue));
      }
   }
}

